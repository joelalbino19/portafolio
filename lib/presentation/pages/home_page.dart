// ignore_for_file: collection_methods_unrelated_type

import 'package:flutter/material.dart';
import 'package:portafolio/services/download_service.dart';
import 'package:hugeicons/hugeicons.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> _sectionKeys = {
    "services": GlobalKey(),
    "skills": GlobalKey(),
    "experience": GlobalKey(),
    "studies": GlobalKey(),
    "hobbies": GlobalKey(),
    "contact": GlobalKey(),
  };

  void _scrollToSection(String section) {
    final keyContext = _sectionKeys[section]?.currentContext;
    if (keyContext != null) {
      Scrollable.ensureVisible(
        keyContext,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      bool isMobile = constraints.maxWidth < 850;
      return Scaffold(
        drawer: isMobile
            ? Drawer(
                backgroundColor: Colors.white,
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    const DrawerHeader(
                      decoration: BoxDecoration(color: Colors.cyan),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 32,
                            backgroundImage:
                                NetworkImage('https://i.pravatar.cc/150?img=3'),
                            backgroundColor: Colors.white,
                          ),
                          SizedBox(height: 12),
                          Text('Joel David Albino',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18)),
                          Text('Fullstack Developer',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 14)),
                        ],
                      ),
                    ),
                    ListTile(
                      leading: const Icon(Icons.home, color: Colors.cyan),
                      title: const Text(
                        'Servicios',
                        style: TextStyle(color: Colors.cyan),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection("services");
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.star, color: Colors.cyan),
                      title: const Text(
                        'Habilidades',
                        style: TextStyle(color: Colors.cyan),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection("skills");
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.work, color: Colors.cyan),
                      title: const Text(
                        'Experiencia',
                        style: TextStyle(color: Colors.cyan),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection("experience");
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.school, color: Colors.cyan),
                      title: const Text(
                        'Estudios',
                        style: TextStyle(color: Colors.cyan),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection("studies");
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.favorite, color: Colors.cyan),
                      title: const Text(
                        'Hobbies',
                        style: TextStyle(color: Colors.cyan),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection("hobbies");
                      },
                    ),
                    ListTile(
                      leading:
                          const Icon(Icons.contact_mail, color: Colors.cyan),
                      title: const Text(
                        'Contacto',
                        style: TextStyle(color: Colors.cyan),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        _scrollToSection("contact");
                      },
                    ),
                    const Divider(),
                    // ListTile(
                    //   leading: const Icon(Icons.download_rounded,
                    //       color: Colors.cyan),
                    //   title: const Text('Descargar CV'),
                    //   onTap: () {
                    //     Navigator.pop(context);
                    //     DownloadService.downloadCV();
                    //   },
                    // ),
                  ],
                ),
              )
            : null,
        body: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              expandedHeight: 450,
              automaticallyImplyLeading: false,
              pinned: true,
              backgroundColor: Colors.grey[900],
              flexibleSpace: LayoutBuilder(
                builder: (context, constraints) {
                  final double delta = constraints.maxHeight - kToolbarHeight;
                  final bool collapsed = delta < 250;
                  final bool collapsed2 = delta < 200;

                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(color: Colors.black.withOpacity(0.6)),

                      // ----- Header colapsado -----
                      if (collapsed)
                        const Positioned(
                          left: 16,
                          top: kToolbarHeight / 4,
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundImage: NetworkImage(
                                  'https://i.pravatar.cc/150?img=3',
                                ),
                                backgroundColor: Colors.cyan,
                              ),
                              SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Joel David Albino",
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "Fullstack Developer",
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.cyan),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      if (!isMobile)
                        Positioned(
                          right: 16,
                          top: kToolbarHeight / 4,
                          child: Row(
                            children: [
                              TextButton(
                                onPressed: () => _scrollToSection("services"),
                                child: const Text("Servicios",
                                    style: TextStyle(color: Colors.white)),
                              ),
                              TextButton(
                                onPressed: () => _scrollToSection("skills"),
                                child: const Text("Habilidades",
                                    style: TextStyle(color: Colors.white)),
                              ),
                              TextButton(
                                onPressed: () => _scrollToSection("experience"),
                                child: const Text("Experiencia",
                                    style: TextStyle(color: Colors.white)),
                              ),
                              TextButton(
                                onPressed: () => _scrollToSection("studies"),
                                child: const Text("Estudios",
                                    style: TextStyle(color: Colors.white)),
                              ),
                              TextButton(
                                onPressed: () => _scrollToSection("hobbies"),
                                child: const Text("Hobbies",
                                    style: TextStyle(color: Colors.white)),
                              ),
                              TextButton(
                                onPressed: () => _scrollToSection("contact"),
                                child: const Text("Contacto",
                                    style: TextStyle(color: Colors.white)),
                              ),
                              const SizedBox(width: 12),
                              // ElevatedButton.icon(
                              //   style: ElevatedButton.styleFrom(
                              //     backgroundColor: Colors.cyan,
                              //     foregroundColor: Colors.white,
                              //     shape: RoundedRectangleBorder(
                              //       borderRadius: BorderRadius.circular(30),
                              //     ),
                              //   ),
                              //   onPressed: () {
                              //     DownloadService.downloadCV();
                              //   },
                              //   icon: const Icon(Icons.download_rounded,
                              //       size: 18),
                              //   label: const Text("CV"),
                              // ),
                            ],
                          ),
                        ),
                      // Botón de menú para móvil
                      if (isMobile)
                        Positioned(
                          right: 16,
                          top: kToolbarHeight / 4,
                          child: Builder(
                            builder: (context) => IconButton(
                              icon: const Icon(Icons.menu_rounded,
                                  color: Colors.white, size: 32),
                              onPressed: () {
                                Scaffold.of(context).openDrawer();
                              },
                            ),
                          ),
                        ),

                      // ----- Header expandido -----
                      if (!collapsed)
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (!collapsed2)
                              const CircleAvatar(
                                radius: 100,
                                backgroundImage: NetworkImage(
                                  'https://i.pravatar.cc/150?img=3',
                                ),
                                backgroundColor: Colors.cyan,
                              ),
                            const SizedBox(height: 16),
                            const Text(
                              'Joel David Albino',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 28),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Fullstack Developer',
                              style:
                                  TextStyle(color: Colors.cyan, fontSize: 18),
                            ),
                            if (collapsed2) const SizedBox(height: 12),
                            if (collapsed2 || !collapsed2)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 32),
                                child: Text(
                                  'Desarrollador Fullstack con más de 3 años de experiencia en el desarrollo de aplicaciones móviles y web. Especializado en Flutter con enfoque en arquitecturas limpias, integración de APIs RESTful y despliegues en entornos cloud.',
                                  style: TextStyle(
                                      color: Colors.grey[300], fontSize: 14),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                          ],
                        ),
                    ],
                  );
                },
              ),
            ),

            // ------- Secciones -------
            SliverList(
              delegate: SliverChildListDelegate([
                ServiciosSection(key: _sectionKeys['services']),
                HabilidadesSection(key: _sectionKeys['skills']),
                ExperienciaSection(key: _sectionKeys['experience']),
                EstudiosSection(key: _sectionKeys['studies']),
                HobbiesSection(key: _sectionKeys['hobbies']),
                ContactoSection(key: _sectionKeys['contact']),
                FooterSection(),
              ]),
            )
          ],
        ),
      );
    });
  }
}

class PerfilSection extends StatelessWidget {
  const PerfilSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 700;
        return Container(
          color: Colors.grey[900],
          padding: EdgeInsets.symmetric(
              vertical: isMobile ? 32 : 48, horizontal: isMobile ? 8 : 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Text(
                  'PERFIL',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.cyan,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
              isMobile
                  ? Column(
                      children: [
                        const CircleAvatar(
                          radius: 60,
                          backgroundImage: NetworkImage(
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuB1kKtdumh_yQhhEzWkWLsILZ1Im-WZq12gI9VYrzivJqovmcn_iZDRFpIMIuby6klAwEb-5AU_es3Fl7g9bqvLf4pK6AT6WXZZWLv9MLNogg5OFSzmaLjHxKcuXTnScb9eV2MEdvOP45bVWuhIVCo5T61fOeqhN_gB7KSz9_v1d1SrA-L-LlKjn3BxKA-OeoKypgA9MeVl-bo4LXoQcB1DUnM42cWPFhoGq8hIeH4mcIZMusFW3kQvEKojZb2owNmImKxaNr8Rl3w',
                          ),
                          backgroundColor: Colors.cyan,
                        ),
                        const SizedBox(height: 16),
                        ..._perfilTexts(context),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 80,
                          backgroundImage: NetworkImage(
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuB1kKtdumh_yQhhEzWkWLsILZ1Im-WZq12gI9VYrzivJqovmcn_iZDRFpIMIuby6klAwEb-5AU_es3Fl7g9bqvLf4pK6AT6WXZZWLv9MLNogg5OFSzmaLjHxKcuXTnScb9eV2MEdvOP45bVWuhIVCo5T61fOeqhN_gB7KSz9_v1d1SrA-L-LlKjn3BxKA-OeoKypgA9MeVl-bo4LXoQcB1DUnM42cWPFhoGq8hIeH4mcIZMusFW3kQvEKojZb2owNmImKxaNr8Rl3w',
                          ),
                          backgroundColor: Colors.cyan,
                        ),
                        const SizedBox(width: 32),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: _perfilTexts(context),
                          ),
                        ),
                      ],
                    ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF06b6d4),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 32, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                  elevation: 4,
                ),
                onPressed: () {},
                child: const Text('Contáctame',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _perfilTexts(BuildContext context) {
    return [
      Text(
        'Joel David Albino',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 8),
      Text(
        'Fullstack Developer',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.cyan,
              fontWeight: FontWeight.w500,
            ),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 16),
      Text(
        'Desarrollador Fullstack con más de 3 años de experiencia en el desarrollo de aplicaciones móviles y web. Especializado en Flutter con enfoque en arquitecturas limpias, integración de APIs RESTful y despliegues en entornos cloud. Apasionado por crear soluciones innovadoras y de alto impacto.',
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.grey[300],
            ),
        textAlign: TextAlign.center,
      ),
    ];
  }
}

class ServiciosSection extends StatelessWidget {
  const ServiciosSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 700;
        return Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(
              vertical: isMobile ? 32 : 48, horizontal: isMobile ? 8 : 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Text(
                  'SERVICIOS',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.cyan,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _ServicioCard(
                      icon: Icons.phone_android,
                      title: 'Desarrollo Móvil',
                      description:
                          'Creación de aplicaciones nativas e híbridas para iOS y Android utilizando Flutter, garantizando rendimiento y una excelente experiencia de usuario.',
                    ),
                    SizedBox(width: 24),
                    _ServicioCard(
                      icon: Icons.web,
                      title: 'Desarrollo Web',
                      description:
                          'Desarrollo de aplicaciones web responsivas y dinámicas con Angular y React, enfocadas en la usabilidad y la mantenibilidad.',
                    ),
                    SizedBox(width: 24),
                    _ServicioCard(
                      icon: Icons.cloud_queue,
                      title: 'Backend y Cloud',
                      description:
                          'Implementación de APIs RESTful con Node.js y gestión de servicios en la nube como Firebase, GCP y AWS para soluciones escalables.',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ServicioCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const _ServicioCard(
      {required this.icon, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: Colors.cyan),
          const SizedBox(height: 16),
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(description,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.grey[600]),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class HabilidadesSection extends StatelessWidget {
  const HabilidadesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 700;
        return Container(
          color: Colors.grey[100],
          padding: EdgeInsets.symmetric(
              vertical: isMobile ? 32 : 48, horizontal: isMobile ? 8 : 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Text(
                  'HABILIDADES',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.cyan,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: isMobile ? 320 : 420,
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 12,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Habilidades Técnicas',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.cyan,
                                    fontWeight: FontWeight.bold,
                                  ),
                              textAlign: TextAlign.left,
                            ),
                            const SizedBox(height: 16),
                            RichText(
                              text: TextSpan(
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: Colors.grey[900]),
                                children: const [
                                  TextSpan(
                                      text: 'Lenguajes: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  TextSpan(
                                      text:
                                          'Dart, Flutter, Angular, React, React Native, Node.js, TypeScript, JavaScript, Java.'),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            RichText(
                              text: TextSpan(
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: Colors.grey[900]),
                                children: const [
                                  TextSpan(
                                      text: 'Estado: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            RichText(
                              text: TextSpan(
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: Colors.grey[900]),
                                children: const [
                                  TextSpan(
                                      text: 'Backend y APIs: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  TextSpan(
                                      text:
                                          'REST APIs, Firebase, Google Cloud Platform, AWS, SQL Server.'),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            RichText(
                              text: TextSpan(
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: Colors.grey[900]),
                                children: const [
                                  TextSpan(
                                      text: 'Metodologías: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  TextSpan(
                                      text: 'SCRUM, Clean Architecture, MVVM.'),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            RichText(
                              text: TextSpan(
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: Colors.grey[900]),
                                children: const [
                                  TextSpan(
                                      text: 'Herramientas: ',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  TextSpan(
                                      text:
                                          'Git, GitHub, GitLab, Jira, Trello, Postman.'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: isMobile ? 320 : 420,
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 12,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Habilidades Blandas',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.cyan,
                                    fontWeight: FontWeight.bold,
                                  ),
                              textAlign: TextAlign.left,
                            ),
                            const SizedBox(height: 16),
                            ...[
                              'Comunicación efectiva',
                              'Trabajo en equipo',
                              'Pensamiento crítico',
                              'Proactividad y Autonomía',
                              'Resolución de problemas',
                              'Organización y Atención al detalle',
                            ].map((e) => Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 4),
                                  child: Row(
                                    children: [
                                      const Text('• ',
                                          style: TextStyle(
                                              color: Colors.cyan,
                                              fontWeight: FontWeight.bold)),
                                      Expanded(
                                        child: Text(
                                          e,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                  color: Colors.grey[900]),
                                        ),
                                      ),
                                    ],
                                  ),
                                )),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ExperienciaSection extends StatelessWidget {
  const ExperienciaSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 900;
        double spacing = isMobile ? 0 : 24;
        return Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(
              vertical: isMobile ? 32 : 48, horizontal: isMobile ? 8 : 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Text(
                  'EXPERIENCIA',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.cyan,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    const _ExperienciaCard(
                      fecha: 'Septiembre 2024 - Actualidad',
                      cargo: 'Fullstack Developer - ARTDECON de Colombia S.A.S',
                      descripcion:
                          'Desarrollo de aplicaciones móviles y web con Flutter y Angular, implementando Clean Architecture, MVVM e integrando servicios REST y Firebase.',
                    ),
                    SizedBox(width: spacing),
                    const _ExperienciaCard(
                      fecha: 'Enero 2024 - Marzo 2024',
                      cargo: 'Frontend Developer Freelance - GAUILEA',
                      descripcion:
                          'Desarrollo de aplicación web multiplataforma en Angular, creando componentes reutilizables e integrando con Firebase.',
                    ),
                    SizedBox(width: spacing),
                    const _ExperienciaCard(
                      fecha: 'Octubre 2021 - Febrero 2024',
                      cargo: 'Application Developer - LUDYCOM S.A.S',
                      descripcion:
                          'Desarrollo y mantenimiento de aplicaciones móviles híbridas con Flutter. Consumo de APIs RESTful y uso de servicios Firebase / GCP.',
                    ),
                    SizedBox(width: spacing),
                    const _ExperienciaCard(
                      fecha: 'Enero 2021 - Agosto 2021',
                      cargo: 'Trainee Developer - COLMOTICA',
                      descripcion:
                          'Desarrollo de funcionalidades en apps híbridas con React y Firebase. Soporte técnico y trabajo en equipo con SCRUM.',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ExperienciaCard extends StatelessWidget {
  final String fecha;
  final String cargo;
  final String descripcion;
  const _ExperienciaCard({
    required this.fecha,
    required this.cargo,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      height: 260,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            cargo,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: Colors.cyan, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            fecha,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            descripcion,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class EstudiosSection extends StatelessWidget {
  const EstudiosSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 700;
        return Container(
          color: Colors.grey[100],
          padding: EdgeInsets.symmetric(
              vertical: isMobile ? 32 : 48, horizontal: isMobile ? 8 : 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Text(
                  'ESTUDIOS',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.cyan,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    EstudioCard(
                      titulo: 'Ingeniería de Sistemas',
                      institucion: 'Politécnico Costa Atlántica, Barranquilla',
                      periodo: '2023 - Actualidad',
                    ),
                    SizedBox(width: 24),
                    EstudioCard(
                      titulo:
                          'Analista y Desarrollador de Sistemas de Información',
                      institucion: 'SENA, Barranquilla',
                      periodo: '2016 - 2018',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class EstudioCard extends StatelessWidget {
  final String titulo;
  final String institucion;
  final String periodo;

  const EstudioCard({
    Key? key,
    required this.titulo,
    required this.institucion,
    required this.periodo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            titulo,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[900],
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            institucion,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[700],
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            periodo,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[500],
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class HobbiesSection extends StatelessWidget {
  const HobbiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 700;
        return Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(
              vertical: isMobile ? 32 : 48, horizontal: isMobile ? 8 : 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Text(
                  'HOBBIES E INTERESES',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.cyan,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _HobbyCard(
                        icon: HugeIcons.strokeRoundedGameController03,
                        label: 'Videojuegos'),
                    SizedBox(width: 16),
                    _HobbyCard(
                        icon: HugeIcons.strokeRoundedPlayList,
                        label: 'Cine y Series'),
                    SizedBox(width: 16),
                    _HobbyCard(
                        icon: HugeIcons.strokeRoundedSourceCode,
                        label: 'Tecnología'),
                    SizedBox(width: 16),
                    _HobbyCard(
                        icon: HugeIcons.strokeRoundedVolumeLow,
                        label: 'Música'),
                    SizedBox(width: 16),
                    _HobbyCard(
                        icon: HugeIcons.strokeRoundedMotorbike01,
                        label: 'Motos'),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HobbyCard extends StatelessWidget {
  final IconData icon;
  final String label;
  const _HobbyCard({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: Colors.cyan),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class ContactoSection extends StatelessWidget {
  const ContactoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 700;
        return Container(
          color: Colors.grey[900],
          padding: EdgeInsets.symmetric(
              vertical: isMobile ? 32 : 48, horizontal: isMobile ? 8 : 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Text(
                  'CONTACTO',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.cyan,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
              Text(
                'Estoy abierto a nuevas oportunidades y colaboraciones. Si tienes un proyecto en mente o quieres contactarme, no dudes en escribirme.',
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: Colors.grey[300]),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isMobile ? 24 : 32),
              isMobile
                  ? const Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(HugeIcons.strokeRoundedMail02,
                                color: Colors.cyan),
                            SizedBox(width: 8),
                            Text('joelalbino19@gmail.com',
                                style: TextStyle(color: Colors.white)),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(HugeIcons.strokeRoundedCall,
                                color: Colors.cyan),
                            SizedBox(width: 8),
                            Text('+57 301 7132554',
                                style: TextStyle(color: Colors.white)),
                          ],
                        ),
                      ],
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(HugeIcons.strokeRoundedMail02, color: Colors.cyan),
                        SizedBox(width: 8),
                        Text('joelalbino19@gmail.com',
                            style: TextStyle(color: Colors.white)),
                        SizedBox(width: 32),
                        Icon(HugeIcons.strokeRoundedCall, color: Colors.cyan),
                        SizedBox(width: 8),
                        Text('+57 301 7132554',
                            style: TextStyle(color: Colors.white)),
                      ],
                    ),
            ],
          ),
        );
      },
    );
  }
}

class FooterSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[900],
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: Text(
          '© 2024 Joel David Albino. Todos los derechos reservados.',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: Colors.grey[400]),
        ),
      ),
    );
  }
}

@override
Widget build(BuildContext context) {
  return const Center(child: Text('Habilidades'));
}

class ExperienciaPage extends StatelessWidget {
  const ExperienciaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Experiencia'));
  }
}

class EstudiosPage extends StatelessWidget {
  const EstudiosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Estudios'));
  }
}

class HobbiesPage extends StatelessWidget {
  const HobbiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Hobbies'));
  }
}

class ContactoPage extends StatelessWidget {
  const ContactoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Contacto'));
  }
}
