From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_emacs:_migrate_pkgs/build-support/emacs_to_pkgs?= =?utf-8?q?/applications/editors/=E2=80=A6?=
Date: Sun, 02 Jun 2024 21:48:36 +0000
Message-ID: <315949.c2144032069@nixpkgs.nixlore.dev>
In-Reply-To: <315949@nixpkgs.nixlore.dev>
References: <315949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315949#issuecomment-2144032069
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am slightly against this PR because
- `pkgs/build-support/` is a good fit for these files.  There are over 400 other "build-support" files like these in that directory.
- whether Emacs can be migrated to "by-name" is unclear to me, which makes the potential benefit of this PR rather small.
