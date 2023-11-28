From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Tue, 28 Nov 2023 06:10:11 +0000
Message-ID: <270558.c1829180874@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1829180874
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About build failure on x86_64-linux:
- AUCTeX 13.2 can[1] be built using Emacs 29.  However, bumping to that version causes a new build error.  Help is welcome since I am not familiar with AUCTeX.  Note that it is `pkgs.auctex`, not `pkgs.emacs.pkgs.auctex`.  I am not sure if it is necessary to have two separate auctex packages.
- `emacspeak` can be built using Emacs 29 since 57.0.  See https://github.com/NixOS/nixpkgs/pull/270555.
- `anki-editor-view`, `fixed-page-mode`, `flycheck-cfn` and `ox-leanpub` fail to build because of wrong hash of `src`.  These are not caused by this PR.

[1]: https://git.savannah.gnu.org/cgit/auctex.git/commit/?id=19a2607b423f0a0eeb7530e3123cb3b70ccacd6f
