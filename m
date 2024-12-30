From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversionClient: remove vendored swig 3 files; fix build
Date: Mon, 30 Dec 2024 01:32:14 +0000
Message-ID: <369267.c2564937786@nixpkgs.nixlore.dev>
In-Reply-To: <369267@nixpkgs.nixlore.dev>
References: <369267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369267#issuecomment-2564937786
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369267`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- kdePackages.umbrello
- kdePackages.umbrello.debug
- kdePackages.umbrello.dev
- kdePackages.umbrello.devtools

  :x: 1 package failed to build:

- ikiwiki-full

  :white_check_mark: 57 packages built:

- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- cabal2nix
- git-doc (git-doc.debug ,git-doc.doc ,gitFull.doc)
- gitFull
- gitFull.debug
- gitSVN
- gitSVN.debug
- gitSVN.doc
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
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- patroni
- patroni.dist
- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- perl540Packages.SVNSimple
- perl540Packages.SVNSimple.devdoc
- python312Packages.pysvn
- ydiff (python312Packages.ydiff)
- ydiff.dist (python312Packages.ydiff.dist)
- python313Packages.pysvn
- python313Packages.ydiff
- python313Packages.ydiff.dist
- rapidsvn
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

failed builds also fail on master: https://hydra.nixos.org/build/283179983
