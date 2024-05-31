From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_emacs:_migrate_pkgs/build-support/emacs_to_pkgs?= =?utf-8?q?/applications/editors/=E2=80=A6?=
Date: Fri, 31 May 2024 11:45:39 +0000
Message-ID: <315949.c2141866882@nixpkgs.nixlore.dev>
In-Reply-To: <315949@nixpkgs.nixlore.dev>
References: <315949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315949#issuecomment-2141866882
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/by-name` requires all files used by a package should be in a same directory.
Yes, I know Emacs cannot be migrated yet, however keeping related things together (instead of scattered around the codebase) conveys a better organization and avoids hopping over otherwise unrelated directory tress.

And moving files (without editing them) don't affect the blame mechanics.
Indeed this blaming issue was bring at the discussions of the by-name massive migration already.
