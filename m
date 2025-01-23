From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.6.0 -> 3.7.1
Date: Thu, 23 Jan 2025 17:48:07 +0000
Message-ID: <373775.c2610558546@nixpkgs.nixlore.dev>
In-Reply-To: <373775@nixpkgs.nixlore.dev>
References: <373775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373775#issuecomment-2610558546
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373775`

---
### `x86_64-linux`

  :x: 17 packages failed to build:

- discourse
- discourseAllPlugins
- expidus.calculator
- expidus.calculator.debug
- expidus.calculator.pubcache
- expidus.file-manager
- expidus.file-manager.debug
- expidus.file-manager.pubcache
- flutterPackages-source.v3_19
- gitlab
- gitlab-ee
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper

  :white_check_mark: 21 packages built:

- dart
- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- flutterPackages-source.beta (flutterPackages-source.v3_26)
- flutterPackages-source.v3_27 (flutterPackages-source.stable)
- flutterPackages-source.v3_24
- homer
- jekyll
- jsonnet
- jsonnet.doc
- melos
- melos.pubcache
- multipass
- protoc-gen-dart
- protoc-gen-dart.pubcache
- shopware-cli
- voicevox
- vscode-runner
- vscode-runner.pubcache

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper

  :x: 12 packages failed to build:

- discourse
- discourseAllPlugins
- expidus.calculator
- expidus.calculator.debug
- expidus.calculator.pubcache
- expidus.file-manager
- expidus.file-manager.debug
- expidus.file-manager.pubcache
- flutterPackages-source.v3_19
- gitlab
- quarto
- quartoMinimal

  :white_check_mark: 21 packages built:

- dart
- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- flutterPackages-source.beta (flutterPackages-source.v3_26)
- flutterPackages-source.v3_27 (flutterPackages-source.stable)
- flutterPackages-source.v3_24
- gitlab-ee
- homer
- jekyll
- jsonnet
- jsonnet.doc
- melos
- melos.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- shopware-cli
- voicevox
- vscode-runner
- vscode-runner.pubcache

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- quarto
- quartoMinimal

  :white_check_mark: 14 packages built:

- dart
- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- homer
- jekyll
- jsonnet
- jsonnet.doc
- melos
- melos.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- shopware-cli

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- quarto
- quartoMinimal

  :white_check_mark: 14 packages built:

- dart
- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- homer
- jekyll
- jsonnet
- jsonnet.doc
- melos
- melos.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- shopware-cli
