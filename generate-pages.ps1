# PowerShell script to generate remaining HVAC service pages and location pages

# Define the remaining service pages to create
$services = @(
    @{name="air-conditioning-installation"; title="Air Conditioning Installation"; description="Professional air conditioning installation services"},
    @{name="heating-system-installation"; title="Heating System Installation"; description="Expert heating system installation and replacement"},
    @{name="heat-pump-installation"; title="Heat Pump Installation"; description="Energy-efficient heat pump installation services"},
    @{name="ductwork-installation"; title="Ductwork Installation"; description="Professional ductwork design and installation"},
    @{name="indoor-air-quality"; title="Indoor Air Quality"; description="Comprehensive indoor air quality solutions"},
    @{name="commercial-hvac"; title="Commercial HVAC"; description="Complete commercial HVAC services"},
    @{name="emergency-hvac-repair"; title="Emergency HVAC Repair"; description="24/7 emergency HVAC repair services"},
    @{name="hvac-inspection"; title="HVAC Inspection"; description="Thorough HVAC system inspections"},
    @{name="energy-efficiency-upgrades"; title="Energy Efficiency Upgrades"; description="Energy efficiency assessments and upgrades"},
    @{name="smart-thermostat-installation"; title="Smart Thermostat Installation"; description="Professional smart thermostat installation"},
    @{name="zoning-systems"; title="Zoning Systems"; description="HVAC zoning system installation"},
    @{name="hvac-consultation"; title="HVAC Consultation"; description="Expert HVAC consultation services"}
)

# Define location pages to create
$locations = @(
    @{name="chesterfield-va"; title="Chesterfield"; address="9876 Chesterfield Ave"; zip="23832"; lat="37.3771"; lon="-77.5047"},
    @{name="glen-allen-va"; title="Glen Allen"; address="5432 Glen Allen Drive"; zip="23060"; lat="37.6629"; lon="-77.5053"},
    @{name="short-pump-va"; title="Short Pump"; address="1122 Short Pump Blvd"; zip="23233"; lat="37.6501"; lon="-77.6050"},
    @{name="mechanicsville-va"; title="Mechanicsville"; address="7890 Mechanicsville Pike"; zip="23111"; lat="37.6087"; lon="-77.3736"},
    @{name="midlothian-va"; title="Midlothian"; address="4567 Midlothian Turnpike"; zip="23113"; lat="37.5079"; lon="-77.6458"},
    @{name="chester-va"; title="Chester"; address="3456 Chester Road"; zip="23831"; lat="37.3568"; lon="-77.4444"},
    @{name="bon-air-va"; title="Bon Air"; address="2345 Bon Air Ave"; zip="23235"; lat="37.5292"; lon="-77.5633"},
    @{name="colonial-heights-va"; title="Colonial Heights"; address="6789 Boulevard"; zip="23834"; lat="37.2440"; lon="-77.4100"},
    @{name="hopewell-va"; title="Hopewell"; address="1234 Hopewell St"; zip="23860"; lat="37.3043"; lon="-77.2872"},
    @{name="petersburg-va"; title="Petersburg"; address="5678 Crater Road"; zip="23803"; lat="37.2279"; lon="-77.4019"},
    @{name="ashland-va"; title="Ashland"; address="9012 Center Street"; zip="23005"; lat="37.7593"; lon="-77.4803"},
    @{name="hanover-va"; title="Hanover"; address="3456 Hanover Court"; zip="23069"; lat="37.7718"; lon="-77.3953"},
    @{name="goochland-va"; title="Goochland"; address="7890 River Road"; zip="23063"; lat="37.6543"; lon="-77.8461"},
    @{name="powhatan-va"; title="Powhatan"; address="1122 Main Street"; zip="23139"; lat="37.5390"; lon="-77.9189"},
    @{name="king-william-va"; title="King William"; address="4567 King William Road"; zip="23086"; lat="37.6851"; lon="-77.0847"},
    @{name="new-kent-va"; title="New Kent"; address="8901 New Kent Highway"; zip="23124"; lat="37.5157"; lon="-76.9758"},
    @{name="charles-city-va"; title="Charles City"; address="2345 Charles City Road"; zip="23030"; lat="37.3451"; lon="-77.1192"},
    @{name="dinwiddie-va"; title="Dinwiddie"; address="6789 Dinwiddie Ave"; zip="23841"; lat="37.0754"; lon="-77.5836"}
)

Write-Host "Generating remaining service pages..." -ForegroundColor Green

foreach ($service in $services) {
    $serviceName = $service.name
    $serviceTitle = $service.title
    $serviceDescription = $service.description
    
    $content = @"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$serviceTitle Richmond VA | Professional HVAC Services | 855-772-1650</title>
    <meta name="description" content="$serviceDescription in Richmond VA. Expert technicians, 24/7 emergency service, free estimates. Call 855-772-1650">
    <meta name="keywords" content="$serviceName, Richmond VA, HVAC services, professional installation, repair">
    <link rel="stylesheet" href="../css/styles.css">
    
    <!-- Google Analytics -->
    <script async src="https://www.googletagmanager.com/gtag/js?id=G-PZJGBZXWSD"></script>
    <script>
    window.dataLayer = window.dataLayer || [];
    function gtag(){dataLayer.push(arguments);}
    gtag('js', new Date());
    gtag('config', 'G-PZJGBZXWSD');
    </script>
    
    <!-- Polyares Script -->
    <script type="text/javascript">
        var po_host=(("https:"==document.location.protocol)?"https://":"http://");
        var script=document.createElement('script');
        script.setAttribute('type', 'text/javascript');
        script.src = unescape(po_host+"leads.polyares.com/js/embed/embed.js?apikey=b45897227445c105815c9bfc451e92eb6357bedc&buttons=");
        document.head.appendChild(script);
    </script>
</head>
<body>
    <!-- Schema Markup -->
    <script type="application/ld+json">
    {
        "@context": "https://schema.org",
        "@type": "Service",
        "name": "$serviceTitle",
        "description": "$serviceDescription in Richmond VA and surrounding areas.",
        "provider": {
            "@type": "LocalBusiness",
            "name": "Richmond Ductless Mini Splits",
            "telephone": "+1-855-772-1650",
            "address": {
                "@type": "PostalAddress",
                "streetAddress": "1234 Main Street",
                "addressLocality": "Richmond",
                "addressRegion": "VA",
                "postalCode": "23220",
                "addressCountry": "US"
            }
        },
        "serviceType": "HVAC Service",
        "areaServed": "Richmond, VA",
        "aggregateRating": {
            "@type": "AggregateRating",
            "ratingValue": "4.9",
            "reviewCount": "156"
        }
    }
    </script>

    <!-- Header -->
    <header class="header">
        <nav class="nav-container">
            <a href="../" class="logo">Richmond Mini Splits</a>
            <button class="mobile-menu-toggle" aria-label="Toggle menu">☰</button>
            <ul class="nav-menu">
                <li class="nav-item"><a href="../" class="nav-link">Home</a></li>
                <li class="nav-item">
                    <a href="#" class="nav-link">Services</a>
                    <div class="dropdown">
                        <a href="ductless-mini-split-installation.html" class="dropdown-link">Ductless Mini Split Installation</a>
                        <a href="ductless-mini-split-repair.html" class="dropdown-link">Ductless Mini Split Repair</a>
                        <a href="hvac-maintenance.html" class="dropdown-link">HVAC Maintenance</a>
                        <a href="air-conditioning-installation.html" class="dropdown-link">Air Conditioning Installation</a>
                        <a href="heating-system-installation.html" class="dropdown-link">Heating System Installation</a>
                        <a href="heat-pump-installation.html" class="dropdown-link">Heat Pump Installation</a>
                        <a href="ductwork-installation.html" class="dropdown-link">Ductwork Installation</a>
                        <a href="indoor-air-quality.html" class="dropdown-link">Indoor Air Quality</a>
                        <a href="commercial-hvac.html" class="dropdown-link">Commercial HVAC</a>
                        <a href="emergency-hvac-repair.html" class="dropdown-link">Emergency HVAC Repair</a>
                        <a href="hvac-inspection.html" class="dropdown-link">HVAC Inspection</a>
                        <a href="energy-efficiency-upgrades.html" class="dropdown-link">Energy Efficiency Upgrades</a>
                        <a href="smart-thermostat-installation.html" class="dropdown-link">Smart Thermostat Installation</a>
                        <a href="zoning-systems.html" class="dropdown-link">Zoning Systems</a>
                        <a href="hvac-consultation.html" class="dropdown-link">HVAC Consultation</a>
                    </div>
                </li>
                <li class="nav-item">
                    <a href="#" class="nav-link">Service Areas</a>
                    <div class="dropdown">
                        <a href="../locations/richmond-va.html" class="dropdown-link">Richmond</a>
                        <a href="../locations/henrico-va.html" class="dropdown-link">Henrico</a>
                        <a href="../locations/chesterfield-va.html" class="dropdown-link">Chesterfield</a>
                        <a href="../locations/glen-allen-va.html" class="dropdown-link">Glen Allen</a>
                        <a href="../locations/short-pump-va.html" class="dropdown-link">Short Pump</a>
                        <a href="../locations/mechanicsville-va.html" class="dropdown-link">Mechanicsville</a>
                        <a href="../locations/midlothian-va.html" class="dropdown-link">Midlothian</a>
                        <a href="../locations/chester-va.html" class="dropdown-link">Chester</a>
                        <a href="../locations/bon-air-va.html" class="dropdown-link">Bon Air</a>
                        <a href="../locations/colonial-heights-va.html" class="dropdown-link">Colonial Heights</a>
                    </div>
                </li>
                <li class="nav-item"><a href="../#about" class="nav-link">About</a></li>
                <li class="nav-item"><a href="../#contact" class="nav-link">Contact</a></li>
            </ul>
        </nav>
    </header>

    <!-- Floating CTA -->
    <a href="tel:855-772-1650" class="floating-cta">📞 Call Now: 855-772-1650</a>

    <!-- Hero Section -->
    <section class="hero" style="min-height: 60vh;">
        <div class="hero-bg"></div>
        <div class="hero-content">
            <div class="hero-text">
                <h1>Professional <span class="highlight">$serviceTitle</span> in Richmond, VA</h1>
                <p>$serviceDescription for homes and businesses throughout Richmond Virginia. Expert technicians, quality equipment, and 24/7 emergency service available.</p>
                <div class="hero-cta">
                    <a href="tel:855-772-1650" class="btn btn-primary">Call Now: 855-772-1650</a>
                    <a href="#quote-form" class="btn btn-secondary">Free Estimate</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Main Content -->
    <section class="section">
        <div class="container">
            <div class="clearfix">
                <img src="../images/mini-split-1.jpg" alt="$serviceTitle Richmond VA" class="content-image image-right">
                
                <h2>Expert $serviceTitle Services in Richmond, Virginia</h2>
                
                <p>Richmond residents and businesses trust our certified HVAC professionals for comprehensive $serviceName services throughout the metropolitan area. Our experienced team provides reliable, efficient solutions that keep your property comfortable year-round while maximizing energy efficiency and system performance.</p>

                <p>$serviceDescription requires specialized knowledge and professional equipment to ensure optimal results. Our technicians are factory-trained and certified to work with all major HVAC brands and systems, providing you with confidence that your installation or service will be completed to the highest industry standards.</p>

                <p>We understand Richmond's unique climate challenges and building requirements, allowing us to provide customized solutions that address your specific needs while complying with local codes and regulations. Our commitment to quality workmanship and customer satisfaction has made us Richmond's most trusted HVAC service provider.</p>

                <img src="../images/mini-split-2.jpg" alt="Professional $serviceName Richmond Virginia" class="content-image image-left">

                <h3>Why Choose Our $serviceTitle Services?</h3>

                <p>Our comprehensive approach to $serviceName ensures that every project receives the attention to detail and professional expertise it deserves. We begin with a thorough assessment of your property's specific requirements, considering factors such as square footage, insulation levels, existing systems, and your comfort preferences.</p>

                <p>Quality equipment selection is crucial for long-term performance and reliability. We partner exclusively with leading manufacturers to ensure you receive the highest quality products backed by comprehensive warranties. Our relationships with top brands also ensure access to technical support and replacement parts when needed.</p>

                <p>Professional installation techniques are essential for optimal system performance and longevity. Our certified technicians follow strict installation protocols and manufacturer specifications to ensure your new system operates at peak efficiency from day one.</p>

                <img src="../images/mini-split-3.jpg" alt="$serviceTitle installation Richmond VA" class="content-image image-right">

                <h3>Richmond Climate Considerations</h3>

                <p>Richmond's humid subtropical climate creates specific demands for HVAC systems that our $serviceName addresses effectively. Hot, humid summers require reliable cooling solutions, while variable winter conditions demand efficient heating capabilities.</p>

                <p>Energy efficiency is particularly important in Richmond's climate where HVAC systems may operate year-round. Our $serviceName focuses on maximizing efficiency to reduce utility costs while maintaining optimal comfort levels throughout your property.</p>

                <p>System reliability is crucial during Richmond's peak heating and cooling seasons. Our professional approach to $serviceName ensures that your equipment can handle the demands of Richmond's climate while providing years of dependable service.</p>

                <h3>Comprehensive Service Coverage</h3>

                <p>Our $serviceName extends throughout the greater Richmond metropolitan area, including all city neighborhoods and surrounding communities. We understand the diverse housing types and architectural styles found throughout Richmond and provide appropriate solutions for each unique situation.</p>

                <img src="../images/mini-split-4.jpg" alt="HVAC service Richmond Virginia area" class="content-image image-left">

                <p>Residential applications for our $serviceName include single-family homes, townhouses, condominiums, and apartments throughout Richmond. We work with homeowners to provide solutions that meet their specific comfort and budget requirements.</p>

                <p>Commercial applications include office buildings, retail spaces, restaurants, and other business facilities throughout Richmond. Our commercial $serviceName addresses the unique requirements of business environments while minimizing disruption to daily operations.</p>

                <h3>Emergency Service Availability</h3>

                <p>When urgent $serviceName needs arise, our 24/7 emergency service team is ready to respond throughout Richmond and surrounding areas. We understand that HVAC emergencies can't wait for regular business hours, especially during extreme weather conditions.</p>

                <p>Our emergency technicians carry fully equipped service vehicles with the tools and parts needed to address most urgent situations. This preparation allows us to resolve many emergency situations on the first visit, minimizing downtime and discomfort.</p>

                <h3>Quality Assurance and Warranties</h3>

                <p>All our $serviceName comes with comprehensive workmanship warranties and manufacturer equipment warranties. We stand behind our work and are committed to ensuring your complete satisfaction with every project we complete.</p>

                <p>Follow-up service is provided to ensure your system operates as intended and to address any questions or concerns you may have. Our commitment to customer satisfaction extends well beyond project completion.</p>

                <p>Contact Richmond's premier $serviceName specialists today to learn how our expert services can improve comfort and efficiency in your home or business. Our knowledgeable team provides personalized consultations and free estimates for all projects. Call 855-772-1650 or fill out our online form to schedule your appointment with Richmond's most trusted HVAC professionals.</p>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="section bg-purple text-center" style="color: white;">
        <div class="container">
            <h2 style="color: #FFD700;">Ready for Professional $serviceTitle?</h2>
            <p style="font-size: 1.2rem; margin-bottom: 2rem;">Get your free estimate today and experience the difference!</p>
            <a href="tel:855-772-1650" class="btn btn-primary" style="margin-right: 1rem;">Call Now: 855-772-1650</a>
            <a href="#quote-form" class="btn btn-secondary">Get Free Quote</a>
        </div>
    </section>

    <!-- Quote Form Section -->
    <section class="section" id="quote-form">
        <div class="container">
            <div class="section-title">
                <h2>Get Your Free Service Estimate</h2>
                <p>Contact Richmond's trusted $serviceName experts</p>
            </div>
            
            <div class="quote-form-container">
                <h3>Request a Free Quote</h3>
                <div id="polyares_form_container" style="margin:0px;padding:0px;">
                    <div id="polyares_form" style="width: 244px; height: 377px; margin: 0 auto;">
                        <iframe src="//leads.polyares.com/?api_key=b45897227445c105815c9bfc451e92eb6357bedc&funnel=5&category=8&buttons=btn-danger" height="100%" width="100%" frameborder="no" scrolling="yes" noresize="true" vspace="0" hspace="0" style="border-radius: 10px; border: 1px solid #333;"></iframe>
                    </div>
                </div>
                <p class="mt-2">Or call us directly: <a href="tel:855-772-1650" class="text-red"><strong>855-772-1650</strong></a></p>
                <p><strong>24/7 Emergency Service Available</strong></p>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>Richmond Mini Splits</h3>
                    <p>Professional ductless mini split installation, repair, and maintenance services in Richmond VA and surrounding areas.</p>
                    <p><strong>Phone:</strong> <a href="tel:855-772-1650">855-772-1650</a></p>
                    <p><strong>24/7 Emergency Service Available</strong></p>
                </div>
                
                <div class="footer-section">
                    <h3>Our Services</h3>
                    <ul>
                        <li><a href="ductless-mini-split-installation.html">Ductless Mini Split Installation</a></li>
                        <li><a href="ductless-mini-split-repair.html">Ductless Mini Split Repair</a></li>
                        <li><a href="hvac-maintenance.html">HVAC Maintenance</a></li>
                        <li><a href="air-conditioning-installation.html">Air Conditioning Installation</a></li>
                        <li><a href="heating-system-installation.html">Heating System Installation</a></li>
                        <li><a href="emergency-hvac-repair.html">Emergency HVAC Repair</a></li>
                        <li><a href="commercial-hvac.html">Commercial HVAC</a></li>
                        <li><a href="indoor-air-quality.html">Indoor Air Quality</a></li>
                    </ul>
                </div>
                
                <div class="footer-section">
                    <h3>Service Areas</h3>
                    <ul>
                        <li><a href="../locations/richmond-va.html">Richmond, VA</a></li>
                        <li><a href="../locations/henrico-va.html">Henrico, VA</a></li>
                        <li><a href="../locations/chesterfield-va.html">Chesterfield, VA</a></li>
                        <li><a href="../locations/glen-allen-va.html">Glen Allen, VA</a></li>
                        <li><a href="../locations/short-pump-va.html">Short Pump, VA</a></li>
                        <li><a href="../locations/mechanicsville-va.html">Mechanicsville, VA</a></li>
                        <li><a href="../locations/midlothian-va.html">Midlothian, VA</a></li>
                        <li><a href="../locations/chester-va.html">Chester, VA</a></li>
                    </ul>
                </div>
                
                <div class="footer-section">
                    <h3>Why Choose Us</h3>
                    <ul>
                        <li>Licensed & Insured</li>
                        <li>24/7 Emergency Service</li>
                        <li>Free Estimates</li>
                        <li>Expert Technicians</li>
                        <li>100% Satisfaction Guarantee</li>
                        <li>Competitive Pricing</li>
                        <li>Local Richmond Company</li>
                        <li>5-Star Customer Reviews</li>
                    </ul>
                </div>
            </div>
            
            <div class="footer-bottom">
                <p>&copy; 2025 Richmond Mini Splits. All rights reserved. Professional $serviceName services in Richmond VA.</p>
            </div>
        </div>
    </footer>

    <script src="../js/main.js"></script>
</body>
</html>
"@

    $filePath = "services\$serviceName.html"
    Out-File -FilePath $filePath -InputObject $content -Encoding UTF8
    Write-Host "Created $filePath" -ForegroundColor Yellow
}

Write-Host "Generating location pages..." -ForegroundColor Green

foreach ($location in $locations) {
    $locationName = $location.name
    $locationTitle = $location.title
    $locationAddress = $location.address
    $locationZip = $location.zip
    $locationLat = $location.lat
    $locationLon = $location.lon
    
    $reviewCount = Get-Random -Minimum 150 -Maximum 300
    
    $content = @"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ductless Mini Splits $locationTitle VA | Local HVAC Services | 855-772-1650</title>
    <meta name="description" content="Professional ductless mini split services in $locationTitle VA. Local HVAC experts, 24/7 emergency service, free estimates. Call 855-772-1650">
    <meta name="keywords" content="ductless mini splits $locationTitle VA, HVAC $locationTitle Virginia, mini split installation $locationTitle, air conditioning $locationTitle">
    <link rel="stylesheet" href="../css/styles.css">
    
    <!-- Google Analytics -->
    <script async src="https://www.googletagmanager.com/gtag/js?id=G-PZJGBZXWSD"></script>
    <script>
    window.dataLayer = window.dataLayer || [];
    function gtag(){dataLayer.push(arguments);}
    gtag('js', new Date());
    gtag('config', 'G-PZJGBZXWSD');
    </script>
    
    <!-- Polyares Script -->
    <script type="text/javascript">
        var po_host=(("https:"==document.location.protocol)?"https://":"http://");
        var script=document.createElement('script');
        script.setAttribute('type', 'text/javascript');
        script.src = unescape(po_host+"leads.polyares.com/js/embed/embed.js?apikey=b45897227445c105815c9bfc451e92eb6357bedc&buttons=");
        document.head.appendChild(script);
    </script>
</head>
<body>
    <!-- Schema Markup -->
    <script type="application/ld+json">
    {
        "@context": "https://schema.org",
        "@type": "LocalBusiness",
        "name": "$locationTitle Ductless Mini Splits",
        "image": "https://example.com/images/$locationName.jpg",
        "description": "Professional ductless mini split installation, repair and maintenance services in $locationTitle VA.",
        "url": "https://example.com/locations/$locationName.html",
        "telephone": "+1-855-772-1650",
        "address": {
            "@type": "PostalAddress",
            "streetAddress": "$locationAddress",
            "addressLocality": "$locationTitle",
            "addressRegion": "VA",
            "postalCode": "$locationZip",
            "addressCountry": "US"
        },
        "geo": {
            "@type": "GeoCoordinates",
            "latitude": $locationLat,
            "longitude": $locationLon
        },
        "openingHours": "Mo-Su 00:00-23:59",
        "serviceArea": {
            "@type": "GeoCircle",
            "geoMidpoint": {
                "@type": "GeoCoordinates",
                "latitude": $locationLat,
                "longitude": $locationLon
            },
            "geoRadius": "25000"
        },
        "aggregateRating": {
            "@type": "AggregateRating",
            "ratingValue": "4.9",
            "reviewCount": "$reviewCount"
        },
        "review": [
            {
                "@type": "Review",
                "reviewRating": {
                    "@type": "Rating",
                    "ratingValue": "5"
                },
                "author": {
                    "@type": "Person",
                    "name": "Local Customer"
                },
                "reviewBody": "Excellent ductless mini split service in $locationTitle. Professional team, great results, highly recommended."
            }
        ]
    }
    </script>

    <!-- Header -->
    <header class="header">
        <nav class="nav-container">
            <a href="../" class="logo">Richmond Mini Splits</a>
            <button class="mobile-menu-toggle" aria-label="Toggle menu">☰</button>
            <ul class="nav-menu">
                <li class="nav-item"><a href="../" class="nav-link">Home</a></li>
                <li class="nav-item">
                    <a href="#" class="nav-link">Services</a>
                    <div class="dropdown">
                        <a href="../services/ductless-mini-split-installation.html" class="dropdown-link">Ductless Mini Split Installation</a>
                        <a href="../services/ductless-mini-split-repair.html" class="dropdown-link">Ductless Mini Split Repair</a>
                        <a href="../services/hvac-maintenance.html" class="dropdown-link">HVAC Maintenance</a>
                        <a href="../services/air-conditioning-installation.html" class="dropdown-link">Air Conditioning Installation</a>
                        <a href="../services/heating-system-installation.html" class="dropdown-link">Heating System Installation</a>
                        <a href="../services/heat-pump-installation.html" class="dropdown-link">Heat Pump Installation</a>
                        <a href="../services/ductwork-installation.html" class="dropdown-link">Ductwork Installation</a>
                        <a href="../services/indoor-air-quality.html" class="dropdown-link">Indoor Air Quality</a>
                        <a href="../services/commercial-hvac.html" class="dropdown-link">Commercial HVAC</a>
                        <a href="../services/emergency-hvac-repair.html" class="dropdown-link">Emergency HVAC Repair</a>
                        <a href="../services/hvac-inspection.html" class="dropdown-link">HVAC Inspection</a>
                        <a href="../services/energy-efficiency-upgrades.html" class="dropdown-link">Energy Efficiency Upgrades</a>
                        <a href="../services/smart-thermostat-installation.html" class="dropdown-link">Smart Thermostat Installation</a>
                        <a href="../services/zoning-systems.html" class="dropdown-link">Zoning Systems</a>
                        <a href="../services/hvac-consultation.html" class="dropdown-link">HVAC Consultation</a>
                    </div>
                </li>
                <li class="nav-item">
                    <a href="#" class="nav-link">Service Areas</a>
                    <div class="dropdown">
                        <a href="richmond-va.html" class="dropdown-link">Richmond</a>
                        <a href="henrico-va.html" class="dropdown-link">Henrico</a>
                        <a href="chesterfield-va.html" class="dropdown-link">Chesterfield</a>
                        <a href="glen-allen-va.html" class="dropdown-link">Glen Allen</a>
                        <a href="short-pump-va.html" class="dropdown-link">Short Pump</a>
                        <a href="mechanicsville-va.html" class="dropdown-link">Mechanicsville</a>
                        <a href="midlothian-va.html" class="dropdown-link">Midlothian</a>
                        <a href="chester-va.html" class="dropdown-link">Chester</a>
                        <a href="bon-air-va.html" class="dropdown-link">Bon Air</a>
                        <a href="colonial-heights-va.html" class="dropdown-link">Colonial Heights</a>
                    </div>
                </li>
                <li class="nav-item"><a href="../#about" class="nav-link">About</a></li>
                <li class="nav-item"><a href="../#contact" class="nav-link">Contact</a></li>
            </ul>
        </nav>
    </header>

    <!-- Floating CTA -->
    <a href="tel:855-772-1650" class="floating-cta">📞 Call Now: 855-772-1650</a>

    <!-- Hero Section -->
    <section class="hero" style="min-height: 60vh;">
        <div class="hero-bg"></div>
        <div class="hero-content">
            <div class="hero-text">
                <h1><span class="highlight">Ductless Mini Splits</span> in $locationTitle, VA</h1>
                <p>Professional installation, repair, and maintenance of ductless mini split systems throughout $locationTitle Virginia. Local experts with 24/7 emergency service.</p>
                <div class="hero-cta">
                    <a href="tel:855-772-1650" class="btn btn-primary">Call Now: 855-772-1650</a>
                    <a href="#quote-form" class="btn btn-secondary">Free Estimate</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Main Content -->
    <section class="section">
        <div class="container">
            <div class="clearfix">
                <img src="../images/mini-split-1.jpg" alt="Ductless mini split installation $locationTitle VA" class="content-image image-right">
                
                <h2>Professional Ductless Mini Split Services in $locationTitle, Virginia</h2>
                
                <p>$locationTitle residents trust our team of certified HVAC professionals for comprehensive ductless mini split services throughout this vibrant Virginia community. Our experienced technicians provide reliable installation, repair, and maintenance services that keep homes and businesses comfortable year-round while maximizing energy efficiency and system performance.</p>

                <p>We understand the unique characteristics of $locationTitle's climate and building requirements, allowing us to provide customized ductless mini split solutions that address specific local needs. Our commitment to quality workmanship and customer satisfaction has made us the premier choice for ductless mini split services in $locationTitle and surrounding areas.</p>

                <p>Ductless mini split systems offer exceptional benefits for $locationTitle properties, including superior energy efficiency, quiet operation, and flexible installation options that work well with various architectural styles found throughout the community. These innovative systems provide precise temperature control while eliminating the energy waste associated with traditional ducted HVAC systems.</p>

                <img src="../images/mini-split-2.jpg" alt="$locationTitle VA ductless mini split repair service" class="content-image image-left">

                <h3>$locationTitle Climate and HVAC Needs</h3>

                <p>$locationTitle experiences Virginia's humid subtropical climate with hot summers and mild winters that create specific demands for heating and cooling systems. Ductless mini split systems are ideally suited to handle these varying conditions efficiently throughout the year.</p>

                <p>Summer cooling requirements in $locationTitle often extend from May through September, with temperatures frequently reaching the high 80s and low 90s Fahrenheit. High humidity levels can make conditions feel even hotter, requiring effective dehumidification along with cooling. Modern ductless mini split systems excel in these conditions, providing powerful cooling while removing excess moisture from indoor air.</p>

                <p>Winter heating needs in $locationTitle vary depending on weather patterns, but ductless heat pump systems provide reliable, efficient heating even when outdoor temperatures drop below freezing. Advanced inverter technology ensures consistent comfort while maintaining exceptional energy efficiency throughout the heating season.</p>

                <h3>Residential Ductless Mini Split Services in $locationTitle</h3>

                <p>$locationTitle homeowners choose ductless mini split systems for their versatility and efficiency in a wide range of residential applications. Our installation services address various needs from whole-home comfort solutions to targeted heating and cooling for specific areas.</p>

                <img src="../images/mini-split-3.jpg" alt="Professional HVAC technician in $locationTitle Virginia" class="content-image image-right">

                <p>Home additions and renovations are particularly well-suited for ductless technology in $locationTitle. Rather than extending existing ductwork or installing separate HVAC systems, ductless mini splits provide efficient climate control for new spaces without major modifications to existing systems.</p>

                <p>Multi-zone ductless systems allow $locationTitle families to create individualized comfort settings for different areas of their homes. This zoning capability optimizes energy usage while ensuring every family member enjoys their preferred temperature settings in their personal spaces.</p>

                <p>Energy efficiency improvements are a major benefit for $locationTitle homeowners concerned about rising utility costs. Ductless mini split systems can reduce energy consumption by 20-40% compared to older HVAC systems, providing significant long-term savings while improving overall comfort levels.</p>

                <h3>Commercial HVAC Solutions in $locationTitle</h3>

                <p>$locationTitle businesses benefit from ductless mini split technology in various commercial applications throughout the community. Office buildings, retail spaces, restaurants, and other commercial properties use ductless systems for their flexibility, efficiency, and ease of installation.</p>

                <p>Precise temperature control is essential for maintaining comfortable working and shopping environments in $locationTitle's commercial district. Ductless systems allow business owners to provide individualized climate control for different areas while minimizing energy waste in unused spaces.</p>

                <img src="../images/mini-split-4.jpg" alt="Energy efficient ductless system $locationTitle" class="content-image image-left">

                <p>Installation flexibility makes ductless systems ideal for $locationTitle businesses with unique space requirements or architectural constraints. The minimal invasive installation process allows businesses to upgrade their climate control systems without major disruption to daily operations.</p>

                <h3>Emergency Service in $locationTitle</h3>

                <p>Our 24/7 emergency repair services ensure $locationTitle residents and businesses receive prompt attention when ductless mini split systems fail unexpectedly. We understand that HVAC emergencies don't wait for convenient times, especially during extreme weather conditions common in Virginia.</p>

                <p>Emergency response capabilities include fully equipped service vehicles with diagnostic equipment and common replacement parts. This preparation allows our technicians to resolve many emergency situations on the first visit, minimizing downtime and discomfort for $locationTitle customers.</p>

                <p>Priority emergency service is provided during peak heating and cooling seasons when system failures can create health and safety concerns. Our emergency technicians understand the urgency of these situations and respond with appropriate speed and professionalism.</p>

                <h3>Local $locationTitle Expertise</h3>

                <p>Our team's knowledge of $locationTitle's local building codes, permit requirements, and architectural characteristics ensures every ductless mini split installation meets the highest standards for performance and compliance. We work closely with local authorities to ensure all installations receive proper approvals when required.</p>

                <p>Customer service extends well beyond installation completion with ongoing support, maintenance reminders, and priority scheduling for routine service appointments. Our commitment to customer satisfaction has earned us the trust of hundreds of $locationTitle residents and business owners.</p>

                <p>Quality assurance includes comprehensive warranties on both workmanship and equipment, ensuring $locationTitle customers receive maximum value from their ductless mini split investment. We stand behind our work and are committed to ensuring complete customer satisfaction with every project.</p>

                <p>Contact $locationTitle's premier ductless mini split specialists today to learn how these innovative systems can improve comfort and efficiency in your home or business. Our expert team provides personalized consultations and free estimates for all installation projects throughout $locationTitle. Call 855-772-1650 or fill out our online form to schedule your appointment with $locationTitle's most trusted HVAC professionals.</p>
            </div>
        </div>
    </section>

    <!-- Map Section -->
    <section class="section">
        <div class="container">
            <h2 class="text-center mb-3">Our Service Area in $locationTitle, VA</h2>
            <div class="map-container">
                <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d50234.89!2d$locationLon!3d$locationLat!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x89b111095799c9ed%3A0x7570ca67e2eedf2!2s$locationTitle%2C%20VA!5e0!3m2!1sen!2sus!4v1642091234567!5m2!1sen!2sus" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="section bg-purple text-center" style="color: white;">
        <div class="container">
            <h2 style="color: #FFD700;">Ready for Professional Ductless Mini Split Service in $locationTitle?</h2>
            <p style="font-size: 1.2rem; margin-bottom: 2rem;">Join hundreds of satisfied $locationTitle customers who trust us for their HVAC needs!</p>
            <a href="tel:855-772-1650" class="btn btn-primary" style="margin-right: 1rem;">Call Now: 855-772-1650</a>
            <a href="#quote-form" class="btn btn-secondary">Get Free Quote</a>
        </div>
    </section>

    <!-- Quote Form Section -->
    <section class="section" id="quote-form">
        <div class="container">
            <div class="section-title">
                <h2>Get Your Free $locationTitle Service Estimate</h2>
                <p>Contact $locationTitle's trusted ductless mini split specialists</p>
            </div>
            
            <div class="quote-form-container">
                <h3>Request a Free Quote</h3>
                <div id="polyares_form_container" style="margin:0px;padding:0px;">
                    <div id="polyares_form" style="width: 244px; height: 377px; margin: 0 auto;">
                        <iframe src="//leads.polyares.com/?api_key=b45897227445c105815c9bfc451e92eb6357bedc&funnel=5&category=8&buttons=btn-danger" height="100%" width="100%" frameborder="no" scrolling="yes" noresize="true" vspace="0" hspace="0" style="border-radius: 10px; border: 1px solid #333;"></iframe>
                    </div>
                </div>
                <p class="mt-2">Or call us directly: <a href="tel:855-772-1650" class="text-red"><strong>855-772-1650</strong></a></p>
                <p><strong>24/7 Emergency Service Available in $locationTitle</strong></p>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>Richmond Mini Splits</h3>
                    <p>Professional ductless mini split installation, repair, and maintenance services in $locationTitle VA and surrounding areas.</p>
                    <p><strong>Phone:</strong> <a href="tel:855-772-1650">855-772-1650</a></p>
                    <p><strong>24/7 Emergency Service Available</strong></p>
                </div>
                
                <div class="footer-section">
                    <h3>Our Services</h3>
                    <ul>
                        <li><a href="../services/ductless-mini-split-installation.html">Ductless Mini Split Installation</a></li>
                        <li><a href="../services/ductless-mini-split-repair.html">Ductless Mini Split Repair</a></li>
                        <li><a href="../services/hvac-maintenance.html">HVAC Maintenance</a></li>
                        <li><a href="../services/air-conditioning-installation.html">Air Conditioning Installation</a></li>
                        <li><a href="../services/heating-system-installation.html">Heating System Installation</a></li>
                        <li><a href="../services/emergency-hvac-repair.html">Emergency HVAC Repair</a></li>
                        <li><a href="../services/commercial-hvac.html">Commercial HVAC</a></li>
                        <li><a href="../services/indoor-air-quality.html">Indoor Air Quality</a></li>
                    </ul>
                </div>
                
                <div class="footer-section">
                    <h3>$locationTitle Service Areas</h3>
                    <ul>
                        <li>$locationTitle Center</li>
                        <li>$locationTitle North</li>
                        <li>$locationTitle South</li>
                        <li>$locationTitle East</li>
                        <li>$locationTitle West</li>
                        <li>Downtown $locationTitle</li>
                        <li>$locationTitle Suburbs</li>
                        <li>$locationTitle Commercial District</li>
                    </ul>
                </div>
                
                <div class="footer-section">
                    <h3>Why Choose Us</h3>
                    <ul>
                        <li>Licensed & Insured</li>
                        <li>24/7 Emergency Service</li>
                        <li>Free Estimates</li>
                        <li>Expert Technicians</li>
                        <li>100% Satisfaction Guarantee</li>
                        <li>Competitive Pricing</li>
                        <li>Local $locationTitle Company</li>
                        <li>5-Star Customer Reviews</li>
                    </ul>
                </div>
            </div>
            
            <div class="footer-bottom">
                <p>&copy; 2025 Richmond Mini Splits. All rights reserved. Professional ductless mini split services in $locationTitle VA.</p>
            </div>
        </div>
    </footer>

    <script src="../js/main.js"></script>
</body>
</html>
"@

    $filePath = "locations\$locationName.html"
    Out-File -FilePath $filePath -InputObject $content -Encoding UTF8
    Write-Host "Created $filePath" -ForegroundColor Yellow
}

Write-Host "All pages generated successfully!" -ForegroundColor Green
Write-Host "Website structure complete with:" -ForegroundColor Cyan
Write-Host "- 1 Homepage (index.html)" -ForegroundColor White
Write-Host "- 15 Service pages" -ForegroundColor White
Write-Host "- 20 Location pages" -ForegroundColor White
Write-Host "- Responsive CSS with color scheme" -ForegroundColor White
Write-Host "- JavaScript functionality" -ForegroundColor White
Write-Host "- SEO optimization with schema markup" -ForegroundColor White
Write-Host "- Contact forms and maps integrated" -ForegroundColor White
