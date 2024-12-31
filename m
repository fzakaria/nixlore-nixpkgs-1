From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversionClient: remove vendored swig 3 files; fix build
Date: Tue, 31 Dec 2024 03:15:22 +0000
Message-ID: <369267.c2566097292@nixpkgs.nixlore.dev>
In-Reply-To: <369267@nixpkgs.nixlore.dev>
References: <369267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369267#issuecomment-2566097292
X-GitHub-Login: khaneliman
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

  :white_check_mark: 58 packages built:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- cabal2nix
- git-doc (git-doc.debug ,git-doc.doc ,gitFull.doc)
- gitFull
- gitFull.debug
- gitSVN
- gitSVN.debug
- gitSVN.doc
- haskellPackages.cabal2nix-unstable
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

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- kdePackages.umbrello
- kdePackages.umbrello.debug
- kdePackages.umbrello.dev
- kdePackages.umbrello.devtools

  :x: 1 package failed to build:

- ikiwiki-full

  :white_check_mark: 58 packages built:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- cabal2nix
- git-doc (git-doc.debug ,git-doc.doc ,gitFull.doc)
- gitFull
- gitFull.debug
- gitSVN
- gitSVN.debug
- gitSVN.doc
- haskellPackages.cabal2nix-unstable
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

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.pysvn
- python313Packages.pysvn

  :white_check_mark: 38 packages built:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- cabal2nix
- git-doc (git-doc.doc ,gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
- haskellPackages.cabal2nix-unstable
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
- ydiff (python312Packages.ydiff)
- ydiff.dist (python312Packages.ydiff.dist)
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
- vcstool
- vcstool.dist
- wp4nix

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.pysvn
- python313Packages.pysvn

  :white_check_mark: 38 packages built:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- cabal2nix
- git-doc (git-doc.doc ,gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
- haskellPackages.cabal2nix-unstable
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
- ydiff (python312Packages.ydiff)
- ydiff.dist (python312Packages.ydiff.dist)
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
- vcstool
- vcstool.dist
- wp4nix
