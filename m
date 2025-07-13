From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dart: 3.8.0 -> 3.8.1
Date: Sun, 13 Jul 2025 07:36:38 +0000
Message-ID: <423024.c3066692899@nixpkgs.nixlore.dev>
In-Reply-To: <423024@nixpkgs.nixlore.dev>
References: <423024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423024#issuecomment-3066692899
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423024`
Commit: `e0edea7b3378d8806157122ff205b3d74be353f3`

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- expidus.calculator
- expidus.calculator.debug
- expidus.calculator.pubcache
- expidus.file-manager
- expidus.file-manager.debug
- expidus.file-manager.pubcache

  :white_check_mark: 176 packages built:

- adw-gtk3
- ags
- alisthelper
- alisthelper.debug
- alisthelper.pubcache
- bloomeetunes
- bloomeetunes.debug
- bloomeetunes.pubcache
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- chatmcp
- chatmcp.debug
- chatmcp.pubcache
- convertall
- convertall.debug
- convertall.pubcache
- cosmic-settings-daemon
- dart
- dart-sass
- dart-sass.pubcache
- discourse
- discourseAllPlugins
- domine
- domine.pubcache
- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- evolve-core
- evolve-core.debug
- evolve-core.pubcache
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- flclash
- flclash.debug
- flclash.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- fluffychat
- fluffychat-web
- fluffychat-web.pubcache
- fluffychat.debug
- fluffychat.pubcache
- flut-renamer
- flut-renamer.debug
- flut-renamer.pubcache
- flutter (flutter332, flutterPackages-bin.stable, flutterPackages-bin.v3_32, flutterPackages.stable, flutterPackages.v3_32)
- flutter324 (flutterPackages-bin.v3_24, flutterPackages.v3_24)
- flutter327 (flutterPackages-bin.v3_27, flutterPackages.v3_27)
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutterPackages-source.v3_32 (flutterPackages-source.stable)
- flutterPackages-source.v3_24
- flutterPackages-source.v3_27
- flutterPackages-source.v3_29
- fvm
- fvm.pubcache
- gitlab
- gitlab-ee
- gopeed
- gopeed.debug
- gopeed.pubcache
- gpt-box
- gpt-box.debug
- gpt-box.pubcache
- harmony-music
- harmony-music.debug
- harmony-music.pubcache
- hiddify-app
- hiddify-app.debug
- hiddify-app.pubcache
- homer
- hover
- hyprpanel
- intiface-central
- intiface-central.debug
- intiface-central.pubcache
- jekyll
- jellyflix
- jellyflix.debug
- jellyflix.pubcache
- jhentai
- jhentai.debug
- jhentai.pubcache
- jsonnet
- jsonnet.doc
- kazumi
- kazumi.debug
- kazumi.pubcache
- libretrack
- libretrack.debug
- libretrack.pubcache
- localsend
- localsend.debug
- localsend.pubcache
- mangayomi
- mangayomi.debug
- mangayomi.pubcache
- melos
- melos.pubcache
- musicpod
- musicpod.debug
- musicpod.pubcache
- oneanime
- oneanime.debug
- oneanime.pubcache
- pied
- pied.debug
- pied.pubcache
- pilipalax
- pilipalax.debug
- pilipalax.pubcache
- plant-it-frontend
- plant-it-frontend.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- proxypin
- proxypin.debug
- proxypin.pubcache
- python312Packages.flet-cli
- python312Packages.flet-cli.dist
- python312Packages.flet-desktop
- python312Packages.flet-desktop.dist
- python312Packages.flet-web
- python312Packages.flet-web.dist
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- quarto
- quartoMinimal
- redisinsight
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- saber
- saber.debug
- saber.pubcache
- server-box
- server-box.debug
- server-box.pubcache
- shopware-cli
- sideswap
- sideswap.debug
- sideswap.pubcache
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- sly
- sly.debug
- sly.pubcache
- unsure
- unsure.pubcache
- venera
- venera.debug
- venera.pubcache
- voicevox
- vscode-runner
- vscode-runner.pubcache
- windsend
- windsend.debug
- windsend.pubcache
- wox
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `aarch64-linux`

expidus.calculator
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:416:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:153:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:364:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:130:9)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:153:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:93:3)
           &lt;asynchronous suspension&gt;

[   +1 ms] Running 1 shutdown hook
[   +1 ms] Shutdown hooks complete
[   +3 ms] exiting with code 1</pre>

expidus.file-manager
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:416:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:153:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:364:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:130:9)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:153:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:93:3)
           &lt;asynchronous suspension&gt;

[   +1 ms] Running 1 shutdown hook
[        ] Shutdown hooks complete
[   +3 ms] exiting with code 1</pre>
