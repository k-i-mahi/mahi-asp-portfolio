using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;

namespace portfolio
{
    public partial class Index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProjects();
            }
        }

        private void LoadProjects()
        {
            try
            {
                var projects = GetSampleProjects();
                GenerateProjectsHTML(projects);
            }
            catch (Exception)
            {
                var container = FindControl("projectsContainer") as HtmlGenericControl;
                if (container != null)
                {
                    container.InnerHtml = "<div class='col-12 text-center'><p>Projects will be loaded soon.</p></div>";
                }
            }
        }

        private List<Project> GetSampleProjects()
        {
            return new List<Project>
            {
                new Project
                {
                    Id = 1,
                    Title = "Portfolio Website",
                    Description = "A responsive portfolio website built with ASP.NET Web Forms and Bootstrap 5.",
                    ImageUrl = "https://via.placeholder.com/400x250/6366f1/white?text=Portfolio",
                    GithubUrl = "https://github.com/ariyanaftab/portfolio",
                    Technologies = "ASP.NET, C#, Bootstrap, SQL Server"
                },
                new Project
                {
                    Id = 2,
                    Title = "Task Management System", 
                    Description = "A web-based task management application with user authentication.",
                    ImageUrl = "https://via.placeholder.com/400x250/8b5cf6/white?text=Task+Manager",
                    GithubUrl = "https://github.com/ariyanaftab/task-manager",
                    Technologies = "ASP.NET, C#, Entity Framework"
                },
                new Project
                {
                    Id = 3,
                    Title = "Algorithm Visualizer",
                    Description = "Interactive tool to visualize sorting and searching algorithms.",
                    ImageUrl = "https://via.placeholder.com/400x250/10b981/white?text=Algorithm+Viz",
                    GithubUrl = "https://github.com/ariyanaftab/algo-visualizer", 
                    Technologies = "JavaScript, HTML5 Canvas, CSS3"
                }
            };
        }

        private void GenerateProjectsHTML(List<Project> projects)
        {
            var html = "";
            
            foreach (var project in projects)
            {
                var technologies = project.Technologies?.Split(',').Select(t => t.Trim()).ToArray() ?? new string[0];
                var techBadges = string.Join("", technologies.Select(tech => $"<span class='badge bg-primary me-1 mb-1'>{tech}</span>"));
                
                var githubLink = !string.IsNullOrEmpty(project.GithubUrl) ? 
                    $"<a href='{project.GithubUrl}' target='_blank' class='btn btn-outline-light btn-sm me-2'><i class='fab fa-github'></i> Code</a>" : "";

                html += $@"
                <div class='col-lg-4 col-md-6 mb-4'>
                    <div class='card project-card h-100'>
                        <div class='project-image'>
                            <img src='{project.ImageUrl}' class='card-img-top' alt='{project.Title}' 
                                 onerror=""this.src='https://via.placeholder.com/400x250/6366f1/white?text=Project'"">
                            <div class='project-overlay'>
                                <div class='project-actions text-center'>
                                    {githubLink}
                                </div>
                            </div>
                        </div>
                        <div class='card-body'>
                            <h5 class='card-title'>{project.Title}</h5>
                            <p class='card-text'>{project.Description}</p>
                            <div class='mt-3'>
                                {techBadges}
                            </div>
                        </div>
                    </div>
                </div>";
            }
            
            var container = FindControl("projectsContainer") as HtmlGenericControl;
            if (container != null)
            {
                container.InnerHtml = html;
            }
        }
    }

    public class Project
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public string ImageUrl { get; set; }
        public string GithubUrl { get; set; }
        public string Technologies { get; set; }
    }
}