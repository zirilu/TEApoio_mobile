import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:ui_web' as ui_web;
import 'package:web/web.dart' as web;

void main() {
  runApp(const TeaPoioApp());
}

class TeaPoioApp extends StatelessWidget {
  const TeaPoioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TeaPoio',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TeaPoioWebView(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TeaPoioWebView extends StatefulWidget {
  const TeaPoioWebView({super.key});

  @override
  State<TeaPoioWebView> createState() => _TeaPoioWebViewState();
}

class _TeaPoioWebViewState extends State<TeaPoioWebView> {
  final String viewId = 'teapoio-iframe';

  @override
  void initState() {
    super.initState();

    if (kIsWeb) {
      // Register the iframe for web platform
      ui_web.platformViewRegistry.registerViewFactory(
        viewId,
        (int viewId) {
          final iframe = web.HTMLIFrameElement()
            ..src = 'https://frontendteapoio.vercel.app/login'
            ..style.border = 'none'
            ..style.height = '100%'
            ..style.width = '100%';
          return iframe;
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: kIsWeb
            ? HtmlElementView(viewType: viewId)
            : const Center(
                child: Text('Esta plataforma não é suportada para WebView'),
              ),
      ),
    );
  }
}
