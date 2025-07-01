From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musescore: crashes when creating a new score
Date: Tue, 01 Jul 2025 22:16:22 +0000
Message-ID: <421625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421625
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When starting MuseScore 4.5.2, as soon as I finish going through the settings to make a new score and press "Done", MuseScore immediately crashes. 

### Steps to reproduce

1. `mscore`
2. File > New
3. Configure whatever instrument setup and then press "Done"

MuseScore then proceeds to crash.

### Expected behaviour

MuseScore doesn't crash

### Screenshots

_No response_

### Relevant log output

```console
[elnu@elnu:~]$ mscore
QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix
qt.qml.typeregistration: Invalid QML element name "IconCode"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "MusicalSymbolCodes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "ContainerType"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "NavigationEvent"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "MUAccessible"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "CompareType"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "SelectionMode"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "ToolBarItemType"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "DockToolBarAlignment"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "Location"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "CloudVisibility"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "SaveToCloudResponse"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "DirectionTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "SlurTieTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "NoteHead"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "Beam"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "Hairpin"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "OrnamentTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "Dynamic"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "Glissando"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "CommonTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "BarlineTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "MarkerTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "KeySignatureTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "AccidentalTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "FretDiagramTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "LineTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "TextTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "ArticulationTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "AmbitusTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "ChordSymbolTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "BendTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "TremoloBarTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "TremoloTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "VoiceTypes"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "LayoutPanelItemType"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "ShadowNotePopupContent"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "PanelMode"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "StandardButton"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "SaveLocationType"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "GenerateAudioTimePeriodType"; value type names should begin with a lowercase letter
qt.qml.typeregistration: Invalid QML element name "MigrationType"; value type names should begin with a lowercase letter
15:08:56.687 | INFO  | main_thread     | GlobalModule::onPreInit | log path: /home/elnu/.local/share/MuseScore/MuseScore4/logs/MuseScore_250701_150856.log
15:08:56.687 | INFO  | main_thread     | GlobalModule::onPreInit | === Started MuseScore Studio 4.5.2, build:  ===
15:08:56.697 | INFO  | main_thread     | LanguagesService::effectiveLanguageCode | System language code: "en-Latn-US" 
15:08:56.697 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
15:08:56.697 | WARN  | main_thread     | IpcSocket::connect | failed connect to server
15:08:56.697 | INFO  | main_thread     | IpcSocket::connect | success connected to ipc server
15:08:56.697 | INFO  | 139784714438336 | IpcServer::listen | id: "3ba40476224a4d0097271ac6c2a2610e" 
15:08:56.709 | WARN  | main_thread     | DiagnosticsModule::onInit | crash handling disabled
15:08:56.760 | INFO  | main_thread     | LinuxAudioDriver::open | Connected to default with bufferSize 1024, sampleRate 44100, channels:  2
15:08:56.760 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: /home/elnu/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so
15:08:56.760 | ERROR | main_thread     | MuseSamplerResolver::doInit | Incompatible MuseSampler library; ignoring
15:08:56.760 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so
15:08:56.760 | ERROR | main_thread     | MuseSamplerResolver::doInit | Incompatible MuseSampler library; ignoring
15:08:56.760 | INFO  | 139783921718976 | AudioEngine::setAudioChannelsCount | Audio channels: 2
15:08:56.760 | INFO  | 139783921718976 | AudioEngine::setSampleRate | Sample rate: 44100
15:08:56.760 | INFO  | 139783921718976 | AudioEngine::setReadBufferSize | Read buffer size: 1024
15:08:56.762 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/elnu/.local/share/MuseScore/MuseScore4/shortcuts.xml"): device not open
15:08:56.762 | WARN  | main_thread     | Qt              | QIODevice::read (QFile, "/home/elnu/.local/share/MuseScore/MuseScore4/midi_mappings.xml"): device not open
15:08:56.763 | ERROR | main_thread     | ToursService::initTours | failed read file: :/resources/tours.json, err: [406] An error occurred when reading from the file
15:08:56.766 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/elnu/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
15:08:56.766 | WARN  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/elnu/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
15:08:57.130 | INFO  | main_thread     | GuiApp::perform | Using graphics api: "opengl" 
15:08:57.130 | INFO  | main_thread     | GuiApp::perform | Detecting problems with graphics api
15:08:57.556 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

15:08:57.556 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
15:08:57.556 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

15:08:57.556 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
15:08:57.616 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

15:08:57.616 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
15:08:57.617 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

15:08:57.617 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
15:08:57.620 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

15:08:57.620 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
15:08:57.621 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

15:08:57.621 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
15:08:57.627 | WARN  | main_thread     | AbstractMenuModel::makeMenuItem | not found action: manage-plugins
15:08:57.627 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

15:08:57.627 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
15:08:57.628 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

15:08:57.628 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
15:08:57.628 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

15:08:57.628 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
15:08:57.629 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

15:08:57.629 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
15:08:57.629 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

15:08:57.630 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
15:08:57.630 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

15:08:57.630 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
15:08:57.631 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

15:08:57.631 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
15:08:57.631 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9

15:08:57.631 | WARN  | main_thread     | Qt              | qrc:/qml/Muse/UiComponents/FlatButton.qml:186:5: QML Loader: Binding loop detected for property "itemImplicitWidth":
qrc:/qml/Muse/UiComponents/FlatButton.qml:192:9
15:08:57.631 | ERROR | main_thread     | DockWindow::restoreGeometry | Could not restore the window geometry!
15:08:57.636 | INFO  | main_thread     | AudioOutputDeviceController::init | Available output devices changed, checking connection...
15:08:57.640 | ERROR | main_thread     | ExtensionsConfiguration::manifestConfigs | failed read config data, err: [406] An error occurred when reading from the file, file: /home/elnu/.local/share/MuseScore/MuseScore4/plugins/plugins.json
15:08:57.686 | ERROR | main_thread     | DockWindow::restorePageState | Could not restore the state of "Home" !
15:08:57.686 | WARN  | main_thread     | Qt              | QObject::connect(DockToolBar_QMLTYPE_200, WindowContent_QMLTYPE_39): unique connections require a pointer to member function of a QObject subclass
15:08:57.686 | WARN  | main_thread     | Qt              | QObject::connect(DockToolBar_QMLTYPE_200, WindowContent_QMLTYPE_39): unique connections require a pointer to member function of a QObject subclass
15:08:57.686 | WARN  | main_thread     | Qt              | QObject::connect(DockToolBar_QMLTYPE_200, WindowContent_QMLTYPE_39): unique connections require a pointer to member function of a QObject subclass
15:08:57.801 | INFO  | main_thread     | GuiApp::perform | No problems detected with graphics api
15:08:59.524 | ERROR | main_thread     | UpdateScenario::doCheckForUpdate | Unable to check for update, error: [1701] 
15:09:04.740 | INFO  | main_thread     | ActionsDispatcher::doDispatch | try call action: file-new
15:09:04.770 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/Project/NewScoreDialog.qml: Setting initial properties failed: NewScoreDialog does not have a property called sync
15:09:04.801 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/MuseScore/Project/internal/NewScore/ChooseInstrumentsAndTemplatesPage.qml:75: TypeError: Cannot read property 'navigation' of null

15:09:04.801 | WARN  | main_thread     | Qt              | qrc:/qml/MuseScore/Project/internal/NewScore/ChooseInstrumentsAndTemplatesPage.qml:75: TypeError: Cannot read property 'navigation' of null
15:09:07.499 | INFO  | main_thread     | NotationProject::doSave | success save file: "/home/elnu/.local/share/MuseScore/MuseScore4/new_project.mscz" 
15:09:07.506 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

15:09:07.506 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
15:09:07.506 | ERROR | main_thread     | GuiApp::perform | error: qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13

15:09:07.506 | WARN  | main_thread     | Qt              | qrc:/qml/NotationPage/NotationStatusBar.qml:107:9: QML FlatButton: Binding loop detected for property "text":
qrc:/qml/NotationPage/NotationStatusBar.qml:112:13
15:09:07.595 | ERROR | main_thread     | DockWindow::restorePageState | Could not restore the state of "Notation" !
15:09:07.595 | ERROR | main_thread     | crashCallback   | Oops! Application crashed with signal: [11] SIGSEGV-Invalid memory reference
Segmentation fault (core dumped)
```

### Additional context

I tried running MuseScore both on X.org with i3 and on Wayland with Hyprland and the same thing happened on both, so it doesn't have anything to do with display server.

### System metadata

```
[elnu@elnu:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`
```

### Notify maintainers

@vandenoever @doronbehar @orivej

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421625
