From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Tue, 22 Oct 2024 10:02:05 +0000
Message-ID: <350296.c2428845368@nixpkgs.nixlore.dev>
In-Reply-To: <350296@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#issuecomment-2428845368
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 350296` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- datadog-agent
- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.devdoc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- pony-corral
- ponyc

  47 packages built:

- arion
- arion.data
- baresip
- bottles
- bottles-unwrapped
- doodle
- duc
- gnunet
- gnunet-gtk
- gopsuinfo
- grub2 (grub2_light)
- grub2.debug (grub2_light.debug)
- grub2_efi
- grub2_efi.debug
- grub2_pvgrub_image
- grub2_xen
- heroic
- httpfs2
- kcgi
- leocad
- libextractor
- mangohud
- mangohud.doc
- mangohud.man
- mindustry
- mindustry-wayland
- mkcl
- openexrid-unstable
- openexrid-unstable.dev
- openexrid-unstable.lib
- os-prober
- pfixtools
- povray
- setbfree
- taler-challenger
- taler-exchange
- taler-merchant
- taler-sync
- timeshift
- tokyocabinet
- tokyotyrant
- toppler
- vdrPlugins.xineliboutput
- woeusb
- woeusb-ng
- woeusb-ng.dist
- yabridge

--------

AFAICT, ponyc is already broken on master (CC @kamilchm @patternspandemic @redvers). The emscriptenPackages failures look like an unrelated dependency failure to me (CC @jtojnar @qknight). The datadog-agent failure is mine and will be fixed with the next push (I fell for the exact same syntax gotcha again which I was trying to fix …)
