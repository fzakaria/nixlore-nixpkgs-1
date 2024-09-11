From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: fix darwin
Date: Wed, 11 Sep 2024 20:51:42 +0000
Message-ID: <341232.c2344679278@nixpkgs.nixlore.dev>
In-Reply-To: <341232@nixpkgs.nixlore.dev>
References: <341232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341232#issuecomment-2344679278
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 341232` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.pysvn
- python312Packages.pysvn

  2 packages failed to build:

- patroni
- patroni.dist

  34 packages built:

- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- cabal2nix
- git-doc (git-doc.doc ,gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
- luarocks-packages-updater
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- perl536Packages.SVNSimple
- perl536Packages.SVNSimple.devdoc
- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- python311Packages.ydiff
- python311Packages.ydiff.dist
- ydiff (python312Packages.ydiff)
- ydiff.dist (python312Packages.ydiff.dist)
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
