From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: remove obsolete Darwin cruft
Date: Mon, 27 Jan 2025 00:31:12 +0000
Message-ID: <371316.c2614660691@nixpkgs.nixlore.dev>
In-Reply-To: <371316@nixpkgs.nixlore.dev>
References: <371316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371316#issuecomment-2614660691
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371316`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- kdePackages.umbrello
- kdePackages.umbrello.debug
- kdePackages.umbrello.dev
- kdePackages.umbrello.devtools

  :x: 45 packages failed to build:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- cabal2nix
- haskellPackages.cabal2nix-unstable
- hydra
- hydra.doc
- ikiwiki-full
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
- svn-all-fast-export
- svnfs
- thcrap-steam-proton-wrapper
- vcstool
- vcstool.dist
- wp4nix

  :white_check_mark: 14 packages built:

- git-doc (git-doc.debug ,git-doc.doc ,gitFull.doc)
- gitFull
- gitFull.debug
- gitSVN
- gitSVN.debug
- gitSVN.doc
- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- perl540Packages.SVNSimple
- perl540Packages.SVNSimple.devdoc
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn2git

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- kdePackages.umbrello
- kdePackages.umbrello.debug
- kdePackages.umbrello.dev
- kdePackages.umbrello.devtools

  :x: 52 packages failed to build:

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
- ikiwiki-full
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
- svn-all-fast-export
- svn2git
- svnfs
- thcrap-steam-proton-wrapper
- vcstool
- vcstool.dist
- wp4nix

  :white_check_mark: 7 packages built:

- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- perl540Packages.SVNSimple
- perl540Packages.SVNSimple.devdoc
- subversionClient
- subversionClient.dev
- subversionClient.man

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.pysvn
- python313Packages.pysvn

  :x: 26 packages failed to build:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- cabal2nix
- haskellPackages.cabal2nix-unstable
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- patroni
- patroni.dist
- ydiff (python312Packages.ydiff)
- ydiff.dist (python312Packages.ydiff.dist)
- python313Packages.ydiff
- python313Packages.ydiff.dist
- rapidsvn
- subversion
- subversion.dev
- subversion.man
- svn-all-fast-export
- svnfs
- vcstool
- vcstool.dist
- wp4nix

  :white_check_mark: 12 packages built:

- git-doc (git-doc.doc ,gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- perl540Packages.SVNSimple
- perl540Packages.SVNSimple.devdoc
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn2git

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.pysvn
- python313Packages.pysvn

  :x: 26 packages failed to build:

- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- cabal2nix
- haskellPackages.cabal2nix-unstable
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- patroni
- patroni.dist
- ydiff (python312Packages.ydiff)
- ydiff.dist (python312Packages.ydiff.dist)
- python313Packages.ydiff
- python313Packages.ydiff.dist
- rapidsvn
- subversion
- subversion.dev
- subversion.man
- svn-all-fast-export
- svnfs
- vcstool
- vcstool.dist
- wp4nix

  :white_check_mark: 12 packages built:

- git-doc (git-doc.doc ,gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- perl540Packages.SVNSimple
- perl540Packages.SVNSimple.devdoc
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn2git
