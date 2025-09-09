<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="portfolio.Index" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Ariyan Aftab Spandan - Portfolio</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #6366f1;
            --secondary-color: #8b5cf6;
            --text-dark: #1f2937;
            --text-light: #6b7280;
            --bg-light: #f8fafc;
            --white: #ffffff;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            line-height: 1.6;
            color: var(--text-dark);
            background: var(--white);
        }

        .hero-section {
            padding-top: 120px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        
        .navbar {
            background: rgba(255, 255, 255, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
        }
        
        .section {
            padding: 80px 0;
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 50px;
        }
        
        .section-title h2 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 15px;
        }
        
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
        }
        
        .btn-primary {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border: none;
            border-radius: 50px;
            padding: 12px 30px;
        }
        
        .progress {
            height: 10px;
            border-radius: 10px;
        }
        
        .progress-bar {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border-radius: 10px;
        }
        
        .footer {
            background: var(--text-dark);
            color: var(--white);
            padding: 50px 0 30px;
        }
        
        .project-card {
            overflow: hidden;
            transition: all 0.3s ease;
        }
        
        .project-image {
            position: relative;
            overflow: hidden;
            height: 250px;
        }
        
        .project-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: all 0.3s ease;
        }
        
        .project-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(99, 102, 241, 0.9);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: all 0.3s ease;
        }
        
        .project-card:hover .project-overlay {
            opacity: 1;
        }
        
        .project-card:hover .project-image img {
            transform: scale(1.1);
        }
        
        @media (max-width: 768px) {
            .section {
                padding: 60px 0;
            }
            
            .section-title h2 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-light fixed-top">
            <div class="container">
                <a class="navbar-brand fw-bold" href="#home">Ariyan Aftab</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="#home">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="#about">About</a></li>
                        <li class="nav-item"><a class="nav-link" href="#skills">Skills</a></li>
                        <li class="nav-item"><a class="nav-link" href="#projects">Projects</a></li>
                        <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Hero Section -->
        <section id="home" class="hero-section">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-lg-6">
                        <h1 class="display-4 fw-bold mb-3">
                            Hi, I'm <span class="text-warning">Ariyan Aftab Spandan</span>
                        </h1>
                        <h2 class="h4 mb-4">Competitive Programmer & 3rd Year CSE Student at KUET</h2>
                        <p class="lead mb-4">
                            Passionate about solving complex problems through code. I love competitive programming, 
                            building innovative applications, and exploring machine learning.
                        </p>
                        <div class="d-flex gap-3">
                            <a href="#" class="btn btn-primary">
                                <i class="fas fa-download me-2"></i>Download Resume
                            </a>
                            <a href="#contact" class="btn btn-outline-light">
                                <i class="fas fa-envelope me-2"></i>Contact Me
                            </a>
                        </div>
                    </div>
                    <div class="col-lg-6 text-center">
                        <img src="https://via.placeholder.com/400x400/6366f1/white?text=Ariyan" 
                             alt="Ariyan Aftab Spandan" class="img-fluid rounded-circle" style="max-width: 300px;">
                    </div>
                </div>
            </div>
        </section>

        <!-- About Section -->
        <section id="about" class="section">
            <div class="container">
                <div class="section-title">
                    <h2>About Me</h2>
                    <p>Get to know more about my journey and interests</p>
                </div>
                
                <div class="row">
                    <div class="col-lg-8 mx-auto">
                        <p class="lead text-center">
                            I'm a passionate Computer Science student at Khulna University of Engineering and Technology (KUET), 
                            currently in my 3rd year. My journey in programming started with competitive programming, 
                            which has shaped my problem-solving mindset.
                        </p>
                        
                        <div class="row mt-5">
                            <div class="col-md-6">
                                <div class="card p-4 h-100">
                                    <h5><i class="fas fa-graduation-cap me-2 text-primary"></i>Education</h5>
                                    <p><strong>Khulna University of Engineering and Technology</strong><br>
                                    Bachelor of Science in Computer Science and Engineering<br>
                                    <em>3rd Year Student</em></p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="card p-4 h-100">
                                    <h5><i class="fas fa-heart me-2 text-primary"></i>Interests</h5>
                                    <ul class="list-unstyled">
                                        <li><i class="fas fa-chevron-right me-2 text-primary"></i>Competitive Programming</li>
                                        <li><i class="fas fa-chevron-right me-2 text-primary"></i>Web Development</li>
                                        <li><i class="fas fa-chevron-right me-2 text-primary"></i>Machine Learning</li>
                                        <li><i class="fas fa-chevron-right me-2 text-primary"></i>Problem Solving</li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Skills Section -->
        <section id="skills" class="section bg-light">
            <div class="container">
                <div class="section-title">
                    <h2>Skills & Technologies</h2>
                    <p>Technologies and programming languages I work with</p>
                </div>
                
                <div class="row">
                    <div class="col-lg-6 mb-4">
                        <div class="card h-100 p-4">
                            <h5><i class="fas fa-code me-2 text-primary"></i>Programming Languages</h5>
                            
                            <div class="skill-item mb-3">
                                <div class="d-flex justify-content-between mb-2">
                                    <span>C++</span><span>90%</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 90%"></div>
                                </div>
                            </div>
                            
                            <div class="skill-item mb-3">
                                <div class="d-flex justify-content-between mb-2">
                                    <span>C#</span><span>85%</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 85%"></div>
                                </div>
                            </div>
                            
                            <div class="skill-item">
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Python</span><span>80%</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 80%"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-lg-6 mb-4">
                        <div class="card h-100 p-4">
                            <h5><i class="fas fa-tools me-2 text-primary"></i>Frameworks & Tools</h5>
                            
                            <div class="skill-item mb-3">
                                <div class="d-flex justify-content-between mb-2">
                                    <span>ASP.NET</span><span>85%</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 85%"></div>
                                </div>
                            </div>
                            
                            <div class="skill-item mb-3">
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Bootstrap</span><span>90%</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 90%"></div>
                                </div>
                            </div>
                            
                            <div class="skill-item">
                                <div class="d-flex justify-content-between mb-2">
                                    <span>SQL Server</span><span>75%</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 75%"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Projects Section -->
        <section id="projects" class="section">
            <div class="container">
                <div class="section-title">
                    <h2>My Projects</h2>
                    <p>Some of my recent projects that showcase my skills</p>
                </div>
                
                <div class="row" id="projectsContainer" runat="server">
                    <!-- Projects will be loaded here dynamically -->
                </div>
            </div>
        </section>

        <!-- Contact Section -->
        <section id="contact" class="section bg-light">
            <div class="container">
                <div class="section-title">
                    <h2>Get In Touch</h2>
                    <p>Let's connect and discuss opportunities</p>
                </div>
                
                <div class="row">
                    <div class="col-lg-8 mx-auto">
                        <div class="row text-center mb-5">
                            <div class="col-md-4">
                                <i class="fas fa-envelope fa-2x text-primary mb-3"></i>
                                <h5>Email</h5>
                                <p>ariyan.aftab@example.com</p>
                            </div>
                            <div class="col-md-4">
                                <i class="fab fa-github fa-2x text-primary mb-3"></i>
                                <h5>GitHub</h5>
                                <p>github.com/ariyanaftab</p>
                            </div>
                            <div class="col-md-4">
                                <i class="fab fa-linkedin fa-2x text-primary mb-3"></i>
                                <h5>LinkedIn</h5>
                                <p>linkedin.com/in/ariyanaftab</p>
                            </div>
                        </div>
                        
                        <div class="card p-4">
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <input type="text" class="form-control" placeholder="Your Name" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <input type="email" class="form-control" placeholder="Your Email" required>
                                </div>
                            </div>
                            <div class="mb-3">
                                <textarea class="form-control" rows="5" placeholder="Your Message" required></textarea>
                            </div>
                            <div class="text-center">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-paper-plane me-2"></i>Send Message
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer class="footer">
            <div class="container">
                <div class="row">
                    <div class="col-md-6">
                        <h5>Ariyan Aftab Spandan</h5>
                        <p>Competitive Programmer & CSE Student at KUET</p>
                    </div>
                    <div class="col-md-6 text-md-end">
                        <p>&copy; 2024 Ariyan Aftab Spandan. All rights reserved.</p>
                    </div>
                </div>
            </div>
        </footer>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        
        <script>
            // Smooth scrolling
            $(document).ready(function() {
                $('a[href^="#"]').on('click', function(event) {
                    var target = $(this.getAttribute('href'));
                    if( target.length ) {
                        event.preventDefault();
                        $('html, body').stop().animate({
                            scrollTop: target.offset().top - 80
                        }, 1000);
                    }
                });
            });
        </script>
    </form>
</body>
</html>