From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_emacs:_migrate_pkgs/build-support/emacs_to_pkgs?= =?utf-8?q?/applications/editors/=E2=80=A6?=
Date: Fri, 31 May 2024 12:13:41 +0000
Message-ID: <315949.c2141940534@nixpkgs.nixlore.dev>
In-Reply-To: <315949@nixpkgs.nixlore.dev>
References: <315949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315949#issuecomment-2141940534
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgs/by-name` requires all files used by a package should be in a same directory. Yes, I know Emacs cannot be migrated yet

What else prevent Emacs from migrating to by-name if this PR is merged?

> 
> And moving files (without editing them) don't affect the blame mechanics.

Good to know that.  TIL: `git log --follows` can also follow file renaming.
