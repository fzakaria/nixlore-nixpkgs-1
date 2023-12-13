From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-extension-manager: 0.4.2 -> 0.4.3
Date: Wed, 13 Dec 2023 02:29:39 +0000
Message-ID: <273705.c1853169799@nixpkgs.nixlore.dev>
In-Reply-To: <273705@nixpkgs.nixlore.dev>
References: <273705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273705#issuecomment-1853169799
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273705` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome-extension-manager

the log says:
```log
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/0i7fpjjwkladh002l5p5pzp7f0m1dsy2-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/c9wyaysj4fk214z4jjlkd7sw6ya9jd98-gnome-extension-manager-0.4.3 --libdir=/nix/store/c9wyaysj4fk214z4jjlkd7sw6ya9jd98-gnome-extension-manager-0.4.3/lib --libexecdir=/nix/store/c9wyaysj4fk214z4jjlkd7sw6ya9jd98-gnome-extension-manager-0.4.3/libexec --bindir=/nix/store/c9wyaysj4fk214z4jjlkd7sw6ya9jd98-gnome-extension-manager-0.4.3/bin --sbindir=/nix/store/c9wyaysj4fk214z4jjlkd7sw6ya9jd98-gnome-extension-manager-0.4.3/sbin --includedir=/nix/store/c9wyaysj4fk214z4jjlkd7sw6ya9jd98-gnome-extension-manager-0.4.3/include --mandir=/nix/store/c9wyaysj4fk214z4jjlkd7sw6ya9jd98-gnome-extension-manager-0.4.3/share/man --infodir=/nix/store/c9wyaysj4fk214z4jjlkd7sw6ya9jd98-gnome-extension-manager-0.4.3/share/info --localedir=/nix/store/c9wyaysj4fk214z4jjlkd7sw6ya9jd98-gnome-extension-manager-0.4.3/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dofficial=disabled -Dpackage=Nix -Ddistributor=nixpkgs
The Meson build system
Version: 1.2.3
Source dir: /build/source
Build dir: /build/source/build
Build type: native build

meson.build:1:0: ERROR: Value disabled is not boolean (true or false).

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
