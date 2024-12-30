From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversionClient: remove vendored swig 3 files; fix build
Date: Mon, 30 Dec 2024 22:36:17 +0000
Message-ID: <369267.r2526034800@nixpkgs.nixlore.dev>
In-Reply-To: <369267@nixpkgs.nixlore.dev>
References: <369267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369267#pullrequestreview-2526034800
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@paparodeo pysvn seems to be broken now.

(accidentally approved, wanted to post a build result for both Darwin systems)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369267`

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

Reviewed-by: matteo-pacini <matteo-pacini@users.noreply.github.com>
