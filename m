From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_emacs:_migrate_pkgs/build-support/emacs_to_pkgs?= =?utf-8?q?/applications/editors/=E2=80=A6?=
Date: Mon, 03 Jun 2024 00:17:07 +0000
Message-ID: <315949.c2144076459@nixpkgs.nixlore.dev>
In-Reply-To: <315949@nixpkgs.nixlore.dev>
References: <315949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315949#issuecomment-2144076459
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One way to avoid conflict with changes targeting the staging branch is to wait for another staging cycle before merging this PR. It is OK for you?

Yes, it is OK to me.

> I do not follow. That massive rebuild is caused by the changed attributes, such as `buildPhase` and `installPhase`, of derivations, which is orthogonal to file locations.

I was not talking about the migration, apologies for not being clear.

I was saying that this mass-rebuild is very localized: while a modification at (say) meson setup hook propagates over all Nixpkgs, the modification above affects only the Elisp ecosystem.
Therefore, it makes sense to confine these files inside Emacs subdir.
