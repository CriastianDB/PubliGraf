<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PUBLI-GRAF | Neón Flex, Corpóreas, Madera Tallada, Ploteados y Láser</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;600;800&family=Orbitron:wght@600;800&display=swap" rel="stylesheet">
    
    <style>
        /* =========================================
           VARIABLES Y CONFIGURACIÓN BASE
        ========================================= */
        :root {
            --bg-dark: #09090d;
            --bg-card: #12121a;
            --bg-card-hover: #181824;
            --text-main: #f4f4f6;
            --text-muted: #a0a0b0;
            --neon-pink: #ff2a85;
            --neon-cyan: #00f0ff;
            --wood-gold: #d49a55;
            --plotter-purple: #a855f7;
            --laser-red: #ff4d4d;
            --mp-blue: #009ee3;
            --card-gold: #f59e0b;
            --whatsapp-green: #25D366;
            --transition: all 0.35s cubic-bezier(0.25, 0.8, 0.25, 1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
            font-size: 16px;
        }

        body {
            font-family: 'Montserrat', sans-serif;
            background-color: var(--bg-dark);
            color: var(--text-main);
            line-height: 1.6;
            overflow-x: hidden;
        }

        h1, h2, h3, .brand-logo {
            font-family: 'Orbitron', sans-serif;
            letter-spacing: 1px;
        }

        a {
            text-decoration: none;
            color: inherit;
        }

        img {
            max-width: 100%;
            display: block;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* =========================================
           NAVEGACIÓN ADAPTATIVA (SIN HAMBURGUESA)
        ========================================= */
        header {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 1000;
            background: rgba(9, 9, 13, 0.88);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
            padding: 0.9rem 0;
            transition: var(--transition);
        }

        .nav-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 1rem;
        }

        .brand-logo {
            font-size: 1.45rem;
            font-weight: 800;
            color: #fff;
            text-shadow: 0 0 8px var(--neon-cyan), 0 0 20px rgba(0, 240, 255, 0.4);
            white-space: nowrap;
        }

        .brand-logo span {
            color: var(--neon-pink);
            text-shadow: 0 0 8px var(--neon-pink), 0 0 20px rgba(255, 42, 133, 0.5);
        }

        .nav-links {
            display: flex;
            align-items: center;
            list-style: none;
            gap: 1.5rem;
        }

        .nav-links a {
            font-size: 0.9rem;
            font-weight: 600;
            color: var(--text-main);
            position: relative;
            padding: 0.3rem 0;
            transition: var(--transition);
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background: linear-gradient(90deg, var(--neon-cyan), var(--neon-pink));
            transition: width 0.3s ease;
        }

        .nav-links a:hover {
            color: var(--neon-cyan);
        }

        .nav-links a:hover::after {
            width: 100%;
        }

        .nav-cta {
            background: rgba(37, 211, 102, 0.15);
            border: 1px solid var(--whatsapp-green);
            color: var(--whatsapp-green) !important;
            padding: 0.4rem 0.9rem !important;
            border-radius: 50px;
        }

        .nav-cta::after {
            display: none !important;
        }

        .nav-cta:hover {
            background: var(--whatsapp-green);
            color: #000 !important;
            box-shadow: 0 0 15px rgba(37, 211, 102, 0.6);
        }

        /* =========================================
           HERO SECTION & ANIMACIONES NEÓN
        ========================================= */
        .hero {
            min-height: 100vh;
            display: flex;
            align-items: center;
            position: relative;
            padding: 7rem 0 4rem;
            background: 
                radial-gradient(circle at 20% 30%, rgba(255, 42, 133, 0.14), transparent 45%),
                radial-gradient(circle at 80% 70%, rgba(0, 240, 255, 0.14), transparent 45%),
                linear-gradient(to bottom, rgba(9, 9, 13, 0.78), var(--bg-dark)),
                url('1.jpg') center/cover no-repeat;
        }

        .hero-content {
            max-width: 780px;
            z-index: 2;
        }

        .hero-badge {
            display: inline-block;
            padding: 0.4rem 1rem;
            border-radius: 50px;
            background: rgba(0, 240, 255, 0.1);
            border: 1px solid rgba(0, 240, 255, 0.4);
            color: var(--neon-cyan);
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            margin-bottom: 1.5rem;
        }

        .hero h1 {
            font-size: clamp(2rem, 5vw, 3.8rem);
            line-height: 1.15;
            margin-bottom: 1.5rem;
            font-weight: 800;
        }

        .neon-text-pink {
            color: #fff;
            text-shadow: 0 0 7px #fff, 0 0 15px var(--neon-pink), 0 0 30px var(--neon-pink);
            animation: flicker 4s infinite alternate;
        }

        .neon-text-cyan {
            color: #fff;
            text-shadow: 0 0 7px #fff, 0 0 15px var(--neon-cyan), 0 0 30px var(--neon-cyan);
        }

        .hero p {
            font-size: clamp(1rem, 2vw, 1.2rem);
            color: var(--text-muted);
            margin-bottom: 2.2rem;
            max-width: 620px;
        }

        .hero-buttons {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.6rem;
            padding: 0.95rem 1.8rem;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: var(--transition);
            border: none;
        }

        .btn-whatsapp {
            background-color: var(--whatsapp-green);
            color: #06180d;
            box-shadow: 0 0 20px rgba(37, 211, 102, 0.35);
        }

        .btn-whatsapp:hover {
            transform: translateY(-3px);
            box-shadow: 0 0 30px rgba(37, 211, 102, 0.7);
            background-color: #2be370;
        }

        .btn-outline {
            background: transparent;
            color: #fff;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .btn-outline:hover {
            border-color: var(--neon-cyan);
            color: var(--neon-cyan);
            box-shadow: 0 0 18px rgba(0, 240, 255, 0.25);
            transform: translateY(-3px);
        }

        /* =========================================
           SECCIONES GENERALES
        ========================================= */
        section {
            padding: 5.5rem 0;
        }

        .section-header {
            text-align: center;
            max-width: 680px;
            margin: 0 auto 3.8rem;
        }

        .section-header h2 {
            font-size: clamp(1.7rem, 3.5vw, 2.5rem);
            margin-bottom: 0.8rem;
        }

        .section-header p {
            color: var(--text-muted);
            font-size: 1rem;
        }

        /* =========================================
           SERVICIOS & OPCIONES DE COMPRA
        ========================================= */
        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2rem;
        }

        .service-card {
            background: var(--bg-card);
            border-radius: 16px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.06);
            transition: var(--transition);
            display: flex;
            flex-direction: column;
        }

        .service-card:hover {
            transform: translateY(-8px);
            background: var(--bg-card-hover);
        }

        .service-card.neon:hover {
            border-color: var(--neon-pink);
            box-shadow: 0 10px 30px rgba(255, 42, 133, 0.2);
        }

        .service-card.corporea:hover {
            border-color: var(--neon-cyan);
            box-shadow: 0 10px 30px rgba(0, 240, 255, 0.2);
        }

        .service-card.madera:hover {
            border-color: var(--wood-gold);
            box-shadow: 0 10px 30px rgba(212, 154, 85, 0.2);
        }

        .service-card.ploteados:hover {
            border-color: var(--plotter-purple);
            box-shadow: 0 10px 30px rgba(168, 85, 247, 0.22);
        }

        .service-card.laser:hover {
            border-color: var(--laser-red);
            box-shadow: 0 10px 30px rgba(255, 77, 77, 0.22);
        }

        .service-img {
            height: 220px;
            overflow: hidden;
            position: relative;
        }

        .service-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s ease;
        }

        .service-card:hover .service-img img {
            transform: scale(1.08);
        }

        .service-tag {
            position: absolute;
            top: 1rem;
            right: 1rem;
            padding: 0.3rem 0.8rem;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 700;
            background: rgba(9, 9, 13, 0.85);
            backdrop-filter: blur(4px);
        }

        .tag-pink { color: var(--neon-pink); border: 1px solid var(--neon-pink); }
        .tag-cyan { color: var(--neon-cyan); border: 1px solid var(--neon-cyan); }
        .tag-wood { color: var(--wood-gold); border: 1px solid var(--wood-gold); }
        .tag-plotter { color: var(--plotter-purple); border: 1px solid var(--plotter-purple); }
        .tag-laser { color: var(--laser-red); border: 1px solid var(--laser-red); }

        .service-body {
            padding: 1.8rem;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            gap: 1.2rem;
        }

        .service-body h3 {
            font-size: 1.25rem;
            margin-bottom: 0.8rem;
        }

        .service-body p {
            color: var(--text-muted);
            font-size: 0.92rem;
        }

        .payment-box {
            border-top: 1px solid rgba(255, 255, 255, 0.08);
            padding-top: 1rem;
            display: flex;
            flex-direction: column;
            gap: 0.65rem;
        }

        .payment-label {
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: var(--text-muted);
            font-weight: 600;
        }

        .payment-actions {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 0.55rem;
        }

        .pay-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.58rem 0.65rem;
            border-radius: 8px;
            font-size: 0.76rem;
            font-weight: 700;
            text-align: center;
            transition: var(--transition);
        }

        .pay-card {
            background: rgba(245, 158, 11, 0.14);
            border: 1px solid var(--card-gold);
            color: #fcd34d;
        }

        .pay-card:hover {
            background: var(--card-gold);
            color: #09090d;
            box-shadow: 0 0 14px rgba(245, 158, 11, 0.45);
        }

        .pay-mp {
            background: rgba(0, 158, 227, 0.15);
            border: 1px solid var(--mp-blue);
            color: #7dd3fc;
        }

        .pay-mp:hover {
            background: var(--mp-blue);
            color: #ffffff;
            box-shadow: 0 0 14px rgba(0, 158, 227, 0.5);
        }

        .service-link {
            font-size: 0.86rem;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            color: var(--whatsapp-green);
            transition: var(--transition);
            margin-top: 0.15rem;
        }

        .service-link:hover {
            gap: 0.8rem;
            text-shadow: 0 0 10px rgba(37, 211, 102, 0.5);
        }

        /* =========================================
           GALERÍA DE TRABAJOS & MODAL
        ========================================= */
        .gallery-section {
            background: #0d0d14;
        }

        .gallery-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 1.2rem;
        }

        .gallery-item {
            position: relative;
            border-radius: 12px;
            overflow: hidden;
            aspect-ratio: 4 / 3;
            border: 1px solid rgba(255, 255, 255, 0.08);
            cursor: pointer;
        }

        .gallery-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .gallery-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(to top, rgba(9, 9, 13, 0.92), transparent 60%);
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            padding: 1.3rem;
            opacity: 0;
            transition: var(--transition);
        }

        .gallery-item:hover img {
            transform: scale(1.07);
        }

        .gallery-item:hover .gallery-overlay {
            opacity: 1;
        }

        .gallery-overlay h4 {
            font-family: 'Orbitron', sans-serif;
            font-size: 1rem;
            color: #fff;
            margin-bottom: 0.2rem;
        }

        .gallery-overlay span {
            font-size: 0.8rem;
            color: var(--neon-cyan);
        }

        .lightbox-modal {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(5, 5, 8, 0.92);
            backdrop-filter: blur(8px);
            z-index: 2000;
            align-items: center;
            justify-content: center;
            padding: 1.5rem;
        }

        .lightbox-modal.open {
            display: flex;
        }

        .lightbox-box {
            position: relative;
            max-width: 860px;
            width: 100%;
            background: var(--bg-card);
            border: 1px solid rgba(255, 255, 255, 0.14);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.75);
        }

        .lightbox-box img {
            width: 100%;
            max-height: 75vh;
            object-fit: contain;
            background: #07070b;
        }

        .lightbox-caption {
            padding: 1rem 1.4rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 1rem;
            border-top: 1px solid rgba(255, 255, 255, 0.08);
        }

        .lightbox-caption h4 {
            font-family: 'Orbitron', sans-serif;
            font-size: 1rem;
            color: #fff;
        }

        .lightbox-caption span {
            font-size: 0.85rem;
            color: var(--neon-cyan);
        }

        .lightbox-close {
            position: absolute;
            top: 12px;
            right: 12px;
            width: 38px;
            height: 38px;
            border-radius: 50%;
            border: 1px solid rgba(255, 255, 255, 0.25);
            background: rgba(9, 9, 13, 0.85);
            color: #fff;
            font-size: 1.3rem;
            line-height: 1;
            cursor: pointer;
            transition: var(--transition);
        }

        .lightbox-close:hover {
            background: var(--neon-pink);
            border-color: var(--neon-pink);
        }

        /* =========================================
           NOSOTROS / PROCESO DE FABRICACIÓN
        ========================================= */
        .about-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 3rem;
            align-items: center;
        }

        .about-img {
            position: relative;
            border-radius: 16px;
            overflow: hidden;
            border: 1px solid rgba(0, 240, 255, 0.3);
            box-shadow: 0 0 35px rgba(0, 240, 255, 0.12);
        }

        .about-content h2 {
            font-size: clamp(1.6rem, 3vw, 2.3rem);
            margin-bottom: 1.2rem;
        }

        .about-content p {
            color: var(--text-muted);
            margin-bottom: 1.5rem;
        }

        .features-list {
            list-style: none;
            display: grid;
            gap: 0.9rem;
            margin-bottom: 2rem;
        }

        .features-list li {
            display: flex;
            align-items: center;
            gap: 0.8rem;
            font-weight: 600;
            font-size: 0.95rem;
        }

        .check-icon {
            color: var(--neon-cyan);
            font-weight: 800;
        }

        /* =========================================
           SECCIÓN CONTACTO DIRECTO WHATSAPP
        ========================================= */
        .contact-banner {
            background: linear-gradient(135deg, rgba(255, 42, 133, 0.12), rgba(0, 240, 255, 0.12));
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 3.5rem 2rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .contact-banner h2 {
            font-size: clamp(1.6rem, 3.5vw, 2.4rem);
            margin-bottom: 1rem;
        }

        .contact-banner p {
            color: var(--text-muted);
            max-width: 600px;
            margin: 0 auto 2rem;
        }

        .whatsapp-number {
            display: block;
            font-family: 'Orbitron', sans-serif;
            font-size: 1.3rem;
            color: var(--whatsapp-green);
            margin-bottom: 1.8rem;
            letter-spacing: 1px;
        }

        /* =========================================
           FOOTER & BOTÓN FLOTANTE
        ========================================= */
        footer {
            border-top: 1px solid rgba(255, 255, 255, 0.08);
            padding: 2.5rem 0;
            text-align: center;
            color: var(--text-muted);
            font-size: 0.88rem;
        }

        .floating-wsp {
            position: fixed;
            bottom: 22px;
            right: 22px;
            width: 60px;
            height: 60px;
            background-color: var(--whatsapp-green);
            color: #fff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 20px rgba(37, 211, 102, 0.5);
            z-index: 999;
            animation: pulseWsp 2.2s infinite;
            transition: var(--transition);
        }

        .floating-wsp:hover {
            transform: scale(1.1);
        }

        /* =========================================
           ANIMACIONES KEYFRAMES & SCROLL REVEAL
        ========================================= */
        @keyframes flicker {
            0%, 19%, 21%, 23%, 25%, 54%, 56%, 100% {
                opacity: 1;
                text-shadow: 0 0 7px #fff, 0 0 15px var(--neon-pink), 0 0 30px var(--neon-pink);
            }
            20%, 24%, 55% {
                opacity: 0.75;
                text-shadow: none;
            }
        }

        @keyframes pulseWsp {
            0% { box-shadow: 0 0 0 0 rgba(37, 211, 102, 0.7); }
            70% { box-shadow: 0 0 0 16px rgba(37, 211, 102, 0); }
            100% { box-shadow: 0 0 0 0 rgba(37, 211, 102, 0); }
        }

        .reveal {
            opacity: 0;
            transform: translateY(30px);
            transition: opacity 0.8s ease, transform 0.8s ease;
        }

        .reveal.active {
            opacity: 1;
            transform: translateY(0);
        }

        /* =========================================
           ADAPTACIÓN MÓVIL (MENÚ SIN HAMBURGUESA)
        ========================================= */
        @media (max-width: 768px) {
            header {
                padding: 0.65rem 0;
            }

            .nav-container {
                flex-direction: column;
                gap: 0.5rem;
            }

            .brand-logo {
                font-size: 1.25rem;
            }

            .nav-links {
                width: 100%;
                justify-content: center;
                flex-wrap: wrap;
                gap: 0.65rem 0.9rem;
            }

            .nav-links a {
                font-size: 0.78rem;
            }

            .nav-cta {
                padding: 0.28rem 0.75rem !important;
                font-size: 0.76rem !important;
            }

            .hero {
                padding-top: 8.5rem;
                text-align: center;
            }

            .hero-buttons {
                justify-content: center;
            }

            .btn {
                width: 100%;
            }

            section {
                padding: 4rem 0;
            }
        }
    </style>
</head>
<body>

    <!-- ENCABEZADO Y MENÚ ADAPTATIVO -->
    <header>
        <div class="container nav-container">
            <a href="#inicio" class="brand-logo">PUBLI<span>-GRAF</span></a>
            <nav aria-label="Navegación principal">
                <ul class="nav-links">
                    <li><a href="#inicio">Inicio</a></li>
                    <li><a href="#servicios">Servicios</a></li>
                    <li><a href="#trabajos">Trabajos</a></li>
                    <li><a href="#nosotros">Taller</a></li>
                    <li>
                        <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20consultar%20por%20un%20cartel" target="_blank" rel="noopener" class="nav-cta">
                            WhatsApp
                        </a>
                    </li>
                </ul>
            </nav>
        </div>
    </header>

    <!-- SECCIÓN PRINCIPAL (HERO) -> 1.jpg -->
    <section id="inicio" class="hero">
        <div class="container hero-content reveal">
            <span class="hero-badge">Fabricación Directa a Medida</span>
            <h1>
                Iluminamos y damos relieve a tu marca con <span class="neon-text-pink">Neón Flex</span>, 
                <span class="neon-text-cyan">Corpóreas</span> y Madera Tallada
            </h1>
            <p>
                En <strong>PUBLI-GRAF</strong> diseñamos y fabricamos cartelería publicitaria, corte y grabado láser, ploteados de impresión y corte, y piezas en madera tallada para comercios, empresas, eventos y hogares.
            </p>
            <div class="hero-buttons">
                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20me%20gustar%C3%ADa%20pedir%20un%20presupuesto" target="_blank" rel="noopener" class="btn btn-whatsapp">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><path d="M12.031 6.172c-3.181 0-5.767 2.586-5.768 5.766-.001 1.298.38 2.27 1.019 3.287l-.582 2.128 2.182-.573c.978.58 1.911.928 3.145.929 3.178 0 5.767-2.587 5.768-5.766.001-3.187-2.575-5.77-5.764-5.771zm3.392 8.244c-.144.405-.837.774-1.17.824-.299.045-.677.063-1.092-.069-.252-.08-.575-.187-.988-.365-1.739-.751-2.874-2.502-2.961-2.617-.087-.116-.708-.94-.708-1.793s.448-1.273.607-1.446c.159-.173.346-.217.462-.217l.332.006c.106.005.249-.04.39.298.144.347.491 1.2.534 1.287.043.087.072.188.014.304-.058.116-.087.188-.173.289l-.26.304c-.087.086-.177.18-.076.354.101.174.449.741.964 1.201.662.591 1.221.774 1.394.86s.274.072.376-.043c.101-.116.433-.506.549-.68.116-.173.231-.145.39-.087s1.011.477 1.184.564.289.13.332.202c.045.072.045.419-.1.824z"/></svg>
                    Cotizar por WhatsApp
                </a>
                <a href="#servicios" class="btn btn-outline">Explorar Servicios</a>
            </div>
        </div>
    </section>

    <!-- SECCIÓN SERVICIOS -->
    <section id="servicios">
        <div class="container">
            <div class="section-header reveal">
                <h2>Nuestros Servicios</h2>
                <p>Elegí cómo abonar con Tarjeta de Crédito o Mercado Pago, o consultá las medidas disponibles por WhatsApp.</p>
            </div>

            <div class="services-grid">
                <!-- Servicio 1: Neón Flex -> 2.jpg -->
                <article class="service-card neon reveal">
                    <div class="service-img">
                        <span class="service-tag tag-pink">LED 12V / 24V</span>
                        <img src="2.jpg" alt="Cartelería en Neón Flex de PUBLI-GRAF">
                    </div>
                    <div class="service-body">
                        <div>
                            <h3>Cartelería en Neón Flex</h3>
                            <p>Fabricación de carteles luminosos personalizados sobre bases de acrílico cristal o MDF. Ideales para vidrieras, locales gastronómicos, estudios y eventos.</p>
                        </div>

                        <div class="payment-box">
                            <span class="payment-label">Comprar con:</span>
                            <div class="payment-actions">
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Carteler%C3%ADa%20en%20Ne%C3%B3n%20Flex%20abonando%20con%20Tarjeta%20de%20Cr%C3%A9dito.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-card">
                                    Tarjeta Crédito
                                </a>
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Carteler%C3%ADa%20en%20Ne%C3%B3n%20Flex%20por%20Mercado%20Pago.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-mp">
                                    Mercado Pago
                                </a>
                            </div>
                            <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20consultar%20las%20medidas%20disponibles%20para%20Carteler%C3%ADa%20en%20Ne%C3%B3n%20Flex" target="_blank" rel="noopener" class="service-link">
                                Consultar medidas disponibles →
                            </a>
                        </div>
                    </div>
                </article>

                <!-- Servicio 2: Letras Corpóreas -> 3.jpg -->
                <article class="service-card corporea reveal">
                    <div class="service-img">
                        <span class="service-tag tag-cyan">Relieve 3D</span>
                        <img src="3.jpg" alt="Fabricación de letras corpóreas de PUBLI-GRAF">
                    </div>
                    <div class="service-body">
                        <div>
                            <h3>Letras Corpóreas</h3>
                            <p>Logotipos y tipografías con volumen en Polyfan, acrílico, chapa galvanizada y PVC espumado. Opciones con frente luminoso o retroiluminación LED.</p>
                        </div>

                        <div class="payment-box">
                            <span class="payment-label">Comprar con:</span>
                            <div class="payment-actions">
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Letras%20Corp%C3%B3reas%20abonando%20con%20Tarjeta%20de%20Cr%C3%A9dito.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-card">
                                    Tarjeta Crédito
                                </a>
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Letras%20Corp%C3%B3reas%20por%20Mercado%20Pago.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-mp">
                                    Mercado Pago
                                </a>
                            </div>
                            <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20consultar%20las%20medidas%20disponibles%20para%20Letras%20Corp%C3%B3reas" target="_blank" rel="noopener" class="service-link">
                                Consultar medidas disponibles →
                            </a>
                        </div>
                    </div>
                </article>

                <!-- Servicio 3: Maderas Talladas -> 4.jpg -->
                <article class="service-card madera reveal">
                    <div class="service-img">
                        <span class="service-tag tag-wood">Ruteado CNC</span>
                        <img src="4.jpg" alt="Carteles en madera tallada de PUBLI-GRAF">
                    </div>
                    <div class="service-body">
                        <div>
                            <h3>Maderas Talladas</h3>
                            <p>Carteles tallados y grabados con router CNC en maderas duras seleccionadas, terminados con lacas protectoras para quinchos, cabañas, frentes y regalos.</p>
                        </div>

                        <div class="payment-box">
                            <span class="payment-label">Comprar con:</span>
                            <div class="payment-actions">
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Maderas%20Talladas%20abonando%20con%20Tarjeta%20de%20Cr%C3%A9dito.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-card">
                                    Tarjeta Crédito
                                </a>
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Maderas%20Talladas%20por%20Mercado%20Pago.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-mp">
                                    Mercado Pago
                                </a>
                            </div>
                            <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20consultar%20las%20medidas%20disponibles%20para%20Maderas%20Talladas" target="_blank" rel="noopener" class="service-link">
                                Consultar medidas disponibles →
                            </a>
                        </div>
                    </div>
                </article>

                <!-- Servicio 4: Ploteados (Impresión y Corte) -> 5.jpg -->
                <article class="service-card ploteados reveal">
                    <div class="service-img">
                        <span class="service-tag tag-plotter">Impresión y Corte</span>
                        <img src="5.jpg" alt="Ploteados con máquinas de impresión y corte de PUBLI-GRAF">
                    </div>
                    <div class="service-body">
                        <div>
                            <h3>Ploteados (Impresión y Corte)</h3>
                            <p>Vinilos de corte e impresión gran formato con máquinas de impresión y corte para vidrieras, vehículos, señalética comercial, etiquetas y promoción.</p>
                        </div>

                        <div class="payment-box">
                            <span class="payment-label">Comprar con:</span>
                            <div class="payment-actions">
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Ploteados%20(Impresi%C3%B3n%20y%20Corte)%20abonando%20con%20Tarjeta%20de%20Cr%C3%A9dito.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-card">
                                    Tarjeta Crédito
                                </a>
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Ploteados%20(Impresi%C3%B3n%20y%20Corte)%20por%20Mercado%20Pago.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-mp">
                                    Mercado Pago
                                </a>
                            </div>
                            <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20consultar%20las%20medidas%20disponibles%20para%20Ploteados%20(Impresi%C3%B3n%20y%20Corte)" target="_blank" rel="noopener" class="service-link">
                                Consultar medidas disponibles →
                            </a>
                        </div>
                    </div>
                </article>

                <!-- Servicio 5: Corte y Grabado Láser -> 6.jpg -->
                <article class="service-card laser reveal">
                    <div class="service-img">
                        <span class="service-tag tag-laser">Precisión Láser</span>
                        <img src="6.jpg" alt="Corte y grabado láser de PUBLI-GRAF">
                    </div>
                    <div class="service-body">
                        <div>
                            <h3>Corte y Grabado Láser</h3>
                            <p>Corte y grabado de alta precisión sobre MDF, acrílico, madera y materiales especiales para piezas decorativas, calados, señalética y producción por lotes.</p>
                        </div>

                        <div class="payment-box">
                            <span class="payment-label">Comprar con:</span>
                            <div class="payment-actions">
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Corte%20y%20Grabado%20L%C3%A1ser%20abonando%20con%20Tarjeta%20de%20Cr%C3%A9dito.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-card">
                                    Tarjeta Crédito
                                </a>
                                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20comprar%20Corte%20y%20Grabado%20L%C3%A1ser%20por%20Mercado%20Pago.%20%C2%BFQu%C3%A9%20medidas%20tienen%20disponibles%3F" target="_blank" rel="noopener" class="pay-btn pay-mp">
                                    Mercado Pago
                                </a>
                            </div>
                            <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20consultar%20las%20medidas%20disponibles%20para%20Corte%20y%20Grabado%20L%C3%A1ser" target="_blank" rel="noopener" class="service-link">
                                Consultar medidas disponibles →
                            </a>
                        </div>
                    </div>
                </article>
            </div>
        </div>
    </section>

    <!-- SECCIÓN GALERÍA DE TRABAJOS -->
    <section id="trabajos" class="gallery-section">
        <div class="container">
            <div class="section-header reveal">
                <h2>Trabajos Realizados</h2>
                <p>Haz clic en cualquier imagen para ampliarla.</p>
            </div>

            <div class="gallery-grid">
                <div class="gallery-item reveal" data-img="2.jpg" data-title="Neón Flex" data-sub="Iluminación Personalizada">
                    <img src="2.jpg" alt="Proyecto Neón Flex">
                    <div class="gallery-overlay">
                        <h4>Neón Flex</h4>
                        <span>Ver imagen ampliada</span>
                    </div>
                </div>
                <div class="gallery-item reveal" data-img="3.jpg" data-title="Letras Corpóreas" data-sub="Volumen y Presencia 3D">
                    <img src="3.jpg" alt="Proyecto Letras Corpóreas">
                    <div class="gallery-overlay">
                        <h4>Letras Corpóreas</h4>
                        <span>Ver imagen ampliada</span>
                    </div>
                </div>
                <div class="gallery-item reveal" data-img="4.jpg" data-title="Maderas Talladas" data-sub="Tallado y Terminación Artesanal">
                    <img src="4.jpg" alt="Proyecto Madera Tallada">
                    <div class="gallery-overlay">
                        <h4>Maderas Talladas</h4>
                        <span>Ver imagen ampliada</span>
                    </div>
                </div>
                <div class="gallery-item reveal" data-img="5.jpg" data-title="Ploteados" data-sub="Impresión y Corte de Precisión">
                    <img src="5.jpg" alt="Proyecto Ploteado">
                    <div class="gallery-overlay">
                        <h4>Ploteados</h4>
                        <span>Ver imagen ampliada</span>
                    </div>
                </div>
                <div class="gallery-item reveal" data-img="6.jpg" data-title="Corte y Grabado Láser" data-sub="Calado y Grabado Detallado">
                    <img src="6.jpg" alt="Proyecto Corte y Grabado Láser">
                    <div class="gallery-overlay">
                        <h4>Corte y Grabado Láser</h4>
                        <span>Ver imagen ampliada</span>
                     </div>
                </div>   
                 <div class="gallery-item reveal" data-img="7.jpg" data-title="Corte y Grabado Láser" data-sub="Calado y Grabado Detallado">
                    <img src="6.jpg" alt="Proyecto Corte y Grabado Láser">
                    <div class="gallery-overlay">
                        <h4>Corte y Grabado Láser</h4>
                        <span>Ver imagen ampliada</span>
                    </div>
                </div>       
                    </div>
                </div>
                <div class="gallery-item reveal" data-img="1.jpg" data-title="Producción Integral" data-sub="Diseño y Fabricación Propia">
                    <img src="1.jpg" alt="Proyecto Destacado PUBLI-GRAF">
                    <div class="gallery-overlay">
                        <h4>Producción Integral</h4>
                        <span>Ver imagen ampliada</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- MODAL VISOR DE IMÁGENES -->
    <div id="lightboxModal" class="lightbox-modal" role="dialog" aria-modal="true" aria-label="Vista ampliada de imagen">
        <div class="lightbox-box">
            <button type="button" class="lightbox-close" id="lightboxClose" aria-label="Cerrar visor">&times;</button>
            <img id="lightboxImg" src="" alt="">
            <div class="lightbox-caption">
                <h4 id="lightboxTitle"></h4>
                <span id="lightboxSub"></span>
            </div>
        </div>
    </div>

    <!-- SECCIÓN TALLER / NOSOTROS -> 6.jpg -->
    <section id="nosotros">
        <div class="container about-grid">
            <div class="about-img reveal">
                <img src="6.jpg" alt="Taller y maquinaria de PUBLI-GRAF">
            </div>
            <div class="about-content reveal">
                <h2>Fabricación Propia y Atención Personalizada</h2>
                <p>
                    En <strong>PUBLI-GRAF</strong> acompañamos tu proyecto desde el boceto inicial hasta la entrega final. Trabajamos sin intermediarios para garantizarte terminaciones prolijas, materiales durables y opciones de pago cómodas con Tarjeta de Crédito o Mercado Pago.
                </p>
                <ul class="features-list">
                    <li><span class="check-icon">✦</span> Diseño previo digital antes de fabricar</li>
                    <li><span class="check-icon">✦</span> Corte y grabado láser, máquinas de impresión y corte y router CNC</li>
                    <li><span class="check-icon">✦</span> Pagos con Tarjeta de Crédito y Mercado Pago</li>
                    <li><span class="check-icon">✦</span> Asesoramiento directo por WhatsApp</li>
                </ul>
                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20tengo%20una%20idea%20para%20un%20cartel%20y%20quiero%20asesoramiento" target="_blank" rel="noopener" class="btn btn-outline">
                    Hablar con el Taller
                </a>
            </div>
        </div>
    </section>

    <!-- SECCIÓN CONTACTO (SOLO WHATSAPP) -->
    <section id="contacto">
        <div class="container">
            <div class="contact-banner reveal">
                <h2>¿Listo para darle vida a tu cartel?</h2>
                <p>Envianos tu logo, idea o consultá las medidas disponibles por WhatsApp y coordinamos tu compra con Tarjeta de Crédito o Mercado Pago.</p>
                <span class="whatsapp-number">+54 362 486 4865</span>
                <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20quiero%20solicitar%20un%20presupuesto" target="_blank" rel="noopener" class="btn btn-whatsapp">
                    Enviar Mensaje por WhatsApp
                </a>
            </div>
        </div>
    </section>

    <!-- PIE DE PÁGINA -->
    <footer>
        <div class="container">
            <p><strong>PUBLI-GRAF</strong> — Cartelería en Neón Flex, Letras Corpóreas, Maderas Talladas, Ploteados y Corte y Grabado Láser.</p>
            <p style="margin-top: 0.4rem;">Contacto exclusivo WhatsApp: +54 362 486 4865 &copy; <span id="year"></span></p>
        </div>
    </footer>

    <!-- BOTÓN FLOTANTE DE WHATSAPP -->
    <a href="https://wa.me/543624864865?text=Hola%20PUBLI-GRAF,%20me%20comunico%20desde%20la%20web" target="_blank" rel="noopener" class="floating-wsp" aria-label="Contactar por WhatsApp">
        <svg width="32" height="32" viewBox="0 0 24 24" fill="currentColor"><path d="M12.031 6.172c-3.181 0-5.767 2.586-5.768 5.766-.001 1.298.38 2.27 1.019 3.287l-.582 2.128 2.182-.573c.978.58 1.911.928 3.145.929 3.178 0 5.767-2.587 5.768-5.766.001-3.187-2.575-5.77-5.764-5.771zm3.392 8.244c-.144.405-.837.774-1.17.824-.299.045-.677.063-1.092-.069-.252-.08-.575-.187-.988-.365-1.739-.751-2.874-2.502-2.961-2.617-.087-.116-.708-.94-.708-1.793s.448-1.273.607-1.446c.159-.173.346-.217.462-.217l.332.006c.106.005.249-.04.39.298.144.347.491 1.2.534 1.287.043.087.072.188.014.304-.058.116-.087.188-.173.289l-.26.304c-.087.086-.177.18-.076.354.101.174.449.741.964 1.201.662.591 1.221.774 1.394.86s.274.072.376-.043c.101-.116.433-.506.549-.68.116-.173.231-.145.39-.087s1.011.477 1.184.564.289.13.332.202c.045.072.045.419-.1.824z"/></svg>
    </a>

    <!-- SCRIPTS PARA ANIMACIONES, MODAL Y AÑO ACTUAL -->
    <script>
        // Actualizar año automáticamente en el footer
        document.getElementById('year').textContent = new Date().getFullYear();

        // Animación moderna de aparición al hacer scroll (Intersection Observer)
        const revealElements = document.querySelectorAll('.reveal');

        const revealObserver = new IntersectionObserver((entries, observer) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('active');
                    observer.unobserve(entry.target);
                }
            });
        }, {
            threshold: 0.12
        });

        revealElements.forEach(el => revealObserver.observe(el));

        // Visor modal para ampliar fotos de la galería
        const modal = document.getElementById('lightboxModal');
        const modalImg = document.getElementById('lightboxImg');
        const modalTitle = document.getElementById('lightboxTitle');
        const modalSub = document.getElementById('lightboxSub');
        const modalClose = document.getElementById('lightboxClose');

        document.querySelectorAll('.gallery-item').forEach(item => {
            item.addEventListener('click', () => {
                modalImg.src = item.dataset.img;
                modalImg.alt = item.dataset.title;
                modalTitle.textContent = item.dataset.title;
                modalSub.textContent = item.dataset.sub;
                modal.classList.add('open');
            });
        });

        function closeModal() {
            modal.classList.remove('open');
            modalImg.src = '';
        }

        modalClose.addEventListener('click', closeModal);
        modal.addEventListener('click', (e) => {
            if (e.target === modal) closeModal();
        });
        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape' && modal.classList.contains('open')) closeModal();
        });
    </script>
</body>
</html>
