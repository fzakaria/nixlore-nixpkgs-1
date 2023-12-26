From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Tue, 26 Dec 2023 18:50:42 +0000
Message-ID: <263345.c1869715953@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#issuecomment-1869715953
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001  I've rebased this PR on [this branch](https://github.com/FlafyDev/nixpkgs/tree/pub2nix-4)
It was a bit tricky so I hope I did it right.

`discourse` and `discourseAllPlugins` don't build on master. It's not due to this PR.

This is the nixpkgs review for 32e3ea18d572250c397694dca1d3158493637357:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- discourse
- discourseAllPlugins

  32 packages built:

- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- expidus.file-manager
- expidus.file-manager.pubcache
- firmware-updater
- firmware-updater.pubcache
- fluffychat
- fluffychat.pubcache
- flutter
- flutter-unwrapped
- hover
- intiface-central
- intiface-central.pubcache
- localsend
- localsend.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- python310Packages.nbdev
- python310Packages.nbdev.dist
- python311Packages.nbdev
- python311Packages.nbdev.dist
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- shopware-cli
- yubioath-flutter
- yubioath-flutter.pubcache

EDIT: Added a few more commits to that branch based on my suggestions. Shouldn't impact nixpkgs-review's result.
