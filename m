From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblas: fix build with boost 1.86
Date: Tue, 31 Dec 2024 09:13:18 +0000
Message-ID: <369334.c2566269830@nixpkgs.nixlore.dev>
In-Reply-To: <369334@nixpkgs.nixlore.dev>
References: <369334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369334#issuecomment-2566269830
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369334`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- gnuk
- kdePackages.umbrello
- kdePackages.umbrello.debug
- kdePackages.umbrello.dev
- kdePackages.umbrello.devtools

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 16 packages failed to build:

- affine
- ananicy
- clatd
- ikiwiki-full
- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- looking-glass-client
- nanoboyadvance
- python312Packages.ltpycld2
- python312Packages.ltpycld2.dist
- python313Packages.ltpycld2
- python313Packages.ltpycld2.dist
- schedtool
- spike
- tayga
- weylus

  :white_check_mark: 86 packages built:

- anydesk
- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- armTrustedFirmwareTools
- biboumi
- bonsai
- cabal2nix
- circt
- circt.dev
- circt.lib
- dnsdbq
- easytier
- fusee-launcher
- gdu
- git-doc (git-doc.debug ,git-doc.doc ,gitFull.doc)
- gitFull
- gitFull.debug
- gitSVN
- gitSVN.debug
- gitSVN.doc
- hareThirdParty.hare-ev
- hydra
- hydra.doc
- kdePackages.kdev-php
- kdePackages.kdev-php.debug
- kdePackages.kdev-php.dev
- kdePackages.kdev-php.devtools
- kdePackages.kdev-python
- kdePackages.kdev-python.debug
- kdePackages.kdev-python.dev
- kdePackages.kdev-python.devtools
- kdePackages.kdevelop
- kdePackages.kdevelop.debug
- kdePackages.kdevelop.dev
- kdePackages.kdevelop.devtools
- kdesvn
- klipper-firmware
- klipper-flash
- lazyjournal
- lgogdownloader
- libLAS
- livekit-libwebrtc
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mangojuice
- nitrokey-trng-rs232-firmware
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- obs-do
- opencomposite
- owmods-cli
- patroni
- patroni.dist
- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- perl540Packages.SVNSimple
- perl540Packages.SVNSimple.devdoc
- pkgsite
- python312Packages.pysvn
- ydiff (python312Packages.ydiff)
- ydiff.dist (python312Packages.ydiff.dist)
- python313Packages.pysvn
- python313Packages.ydiff
- python313Packages.ydiff.dist
- qmk
- qmk.dist
- rapidsvn
- simavr
- slackdump
- subversion
- subversion.dev
- subversion.man
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn-all-fast-export
- svn2git
- svnfs
- thcrap-steam-proton-wrapper
- vcstool
- vcstool.dist
- wp4nix
- zed-editor
