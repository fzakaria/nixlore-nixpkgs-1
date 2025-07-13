From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lisp-modules: import quicklisp dist 2025-06-22
Date: Sun, 13 Jul 2025 19:35:26 +0000
Message-ID: <424897.patch.6b3a44663220@nixpkgs.nixlore.dev>
In-Reply-To: <424897@nixpkgs.nixlore.dev>
References: <424897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424897/commits/6b3a446632207cec5d0de799cdc605903b6c601d
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

State after import: 646 out of 4717 packages fail to build.

Added release note.
---
 doc/release-notes/rl-2511.section.md       |    2 +
 pkgs/development/lisp-modules/imported.nix | 9434 ++++++++++----------
 2 files changed, 4935 insertions(+), 4501 deletions(-)

[nixlore: this patch is 798429 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
diff --git a/pkgs/development/lisp-modules/imported.nix b/pkgs/development/lisp-modules/imported.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6b3a446632207cec5d0de799cdc605903b6c601d.patch
