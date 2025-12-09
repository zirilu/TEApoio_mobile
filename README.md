# TeaPoio - Sistema de Apoio

App WebView desenvolvido em Flutter para acessar o sistema TeaPoio.

## Descrição

TeaPoio é um aplicativo multiplataforma que carrega o sistema web TeaPoio (https://frontendteapoio.vercel.app/login) em uma interface nativa.

- **Android**: Usa WebView nativo
- **Web**: Usa iframe HTML
- **iOS**: Suporte via WebView (não testado)

## Requisitos do Ambiente

### Flutter SDK
- **Flutter**: 3.22.0 ou superior
- **Dart**: 3.4.0 ou superior
- **Canal**: stable

### Para Android
- **Android Studio**: Última versão
- **Android SDK**: API 21 (Android 5.0) ou superior
- **Java**: JDK 11 ou superior
- **Gradle**: 8.4 (já configurado no projeto)

### Para Web
- **Google Chrome**: Versão mais recente
- Nenhuma configuração adicional necessária

### Para Linux Desktop
- Bibliotecas de desenvolvimento GTK3
- WebView não suportado nativamente (use web)

## Instalação

### 1. Instalar Flutter

Se você ainda não tem o Flutter instalado:

```bash
# Clone o repositório Flutter
git clone https://github.com/flutter/flutter.git -b stable

# Adicione ao PATH (adicione ao ~/.bashrc ou ~/.zshrc)
export PATH="$PATH:`pwd`/flutter/bin"

# Verifique a instalação
flutter doctor
```

### 2. Clonar/Extrair o Projeto

```bash
# Se estiver usando o ZIP, extraia primeiro
unzip teapoio.zip
cd teapoio
```

### 3. Instalar Dependências

```bash
flutter pub get
```

### 4. Verificar Configuração

```bash
flutter doctor -v
```

Resolva quaisquer problemas indicados pelo `flutter doctor`.

## Como Executar

### Web (Recomendado para desenvolvimento)

```bash
flutter run -d chrome
```

O aplicativo abrirá automaticamente no Google Chrome.

### Android

#### Emulador

```bash
# Liste os emuladores disponíveis
flutter emulators

# Inicie um emulador
flutter emulators --launch <emulator_id>

# Execute o app
flutter run
```

#### Dispositivo Físico

1. Habilite **Opções do Desenvolvedor** no Android
2. Ative **Depuração USB**
3. Conecte o dispositivo via USB
4. Execute:

```bash
flutter run
```

### Linux Desktop

```bash
flutter run -d linux
```

**Nota**: WebView não funciona no Linux desktop. Use a versão web para desenvolvimento.

## Compilar para Produção

### Android APK

```bash
# APK universal (funciona em todos os dispositivos)
flutter build apk --release

# APK otimizado por arquitetura (menor tamanho)
flutter build apk --split-per-abi --release
```

O APK estará em: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (para Google Play)

```bash
flutter build appbundle --release
```

O bundle estará em: `build/app/outputs/bundle/release/app-release.aab`

### Web

```bash
flutter build web --release
```

Os arquivos estarão em: `build/web/`

## Estrutura do Projeto

```
teapoio/
├── android/          # Código nativo Android
├── ios/              # Código nativo iOS
├── lib/
│   └── main.dart     # Código principal do app
├── web/              # Configuração web
├── pubspec.yaml      # Dependências do projeto
└── README.md         # Este arquivo
```

## Dependências Principais

- `flutter`: SDK principal
- `webview_flutter: ^4.2.2`: WebView para Android/iOS
- `dart:html`: Suporte para iframe na web

## Configurações

### URL do Sistema

Para alterar a URL carregada, edite o arquivo `lib/main.dart`:

```dart
..src = 'https://frontendteapoio.vercel.app/login'
```

### Nome do App

Altere em:
- `pubspec.yaml`: campo `name` e `description`
- `android/app/src/main/AndroidManifest.xml`: campo `android:label`

### ID do Pacote Android

Altere em `android/app/build.gradle`:
```gradle
applicationId = "com.teapoio.app"
```

## Resolução de Problemas

### Erro de Java/Gradle incompatível

O projeto já está configurado com Gradle 8.4. Se encontrar problemas:

```bash
cd android
./gradlew wrapper --gradle-version=8.4
```

### WebView não funciona na web

Isso é esperado. Na web, o app usa iframe HTML ao invés de WebView.

### Erro "flutter: command not found"

Certifique-se de que o Flutter está no PATH:

```bash
export PATH="$PATH:/caminho/para/flutter/bin"
```

### Problemas com dependências

```bash
flutter clean
flutter pub get
```

## Suporte

Para problemas com:
- **Flutter**: https://flutter.dev/docs
- **TeaPoio**: Contate o administrador do sistema

## Licença

Este projeto é propriedade de TeaPoio - Sistema de Apoio.

---

**Desenvolvido com Flutter** 🚀
