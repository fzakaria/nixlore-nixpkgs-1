From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter327: init; flutterPackages-source.v3_26: fix source; flutter324: 3.24.3 -> 3.24.4
Date: Fri, 25 Oct 2024 19:17:58 +0000
Message-ID: <351189.c2438628658@nixpkgs.nixlore.dev>
In-Reply-To: <351189@nixpkgs.nixlore.dev>
References: <351189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351189#issuecomment-2438628658
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quickgui doesn't build in master https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.quickgui.x86_64-linux. so it's fine that it fails

flutterPackages-source.* still fail in x86_64-linux. seems to be because of wrong hashes

Result of `nixpkgs-review pr 351189` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- flutterPackages-source.beta
- flutterPackages-source.stable
- flutterPackages-source.v3_26
- quickgui
- quickgui.debug
- quickgui.pubcache

  32 packages built:

- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- finamp
- finamp.debug
- finamp.pubcache
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- flutter
- flutter327
- hover
- localsend
- localsend.debug
- localsend.pubcache
- musicpod
- musicpod.debug
- musicpod.pubcache
- python311Packages.flet
- python311Packages.flet-runtime
- python311Packages.flet-runtime.dist
- python311Packages.flet.dist
- python312Packages.flet
- python312Packages.flet-runtime
- python312Packages.flet-runtime.dist
- python312Packages.flet.dist
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache
