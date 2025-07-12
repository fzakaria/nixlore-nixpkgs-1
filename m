From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual example for building Emacs with packages does not build
Date: Sat, 12 Jul 2025 19:33:11 +0000
Message-ID: <424472.c3065996544@nixpkgs.nixlore.dev>
In-Reply-To: <424472@nixpkgs.nixlore.dev>
References: <424472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424472#issuecomment-3065996544
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual needs update.

`undo-tree` is now on GNU ELPA, not MELPA, so `epkgs.melpaPackages.undo-tree` raises an error.  It should be changed to `epkgs.elpaPackages.undo-tree`.  However,  as one of Emacs maintainers in Nixpkgs, my recommendation is to just use `epkgs.undo-tree` which hides the details of where this package comes from.
