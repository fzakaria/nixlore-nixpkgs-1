From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejus@jakstys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undocker: 1.2.2 -> 1.2.3 (#341364)
Date: Mon, 16 Sep 2024 12:53:23 +0000
Message-ID: <342298.patch.d38e757ca7ac@nixpkgs.nixlore.dev>
In-Reply-To: <342298@nixpkgs.nixlore.dev>
References: <342298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342298/commits/d38e757ca7acd12fcc4c8f75569dcb591ad12b11
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89217d3cf56ef1297bddd8861e7978693d263c27)
---
 pkgs/tools/misc/undocker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/undocker/default.nix b/pkgs/tools/misc/undocker/default.nix
index 0b6fb57f710e..866c3c94e559 100644
--- a/pkgs/tools/misc/undocker/default.nix
+++ b/pkgs/tools/misc/undocker/default.nix
@@ -4,8 +4,8 @@
 , gnumake
 }:
 let
-  version = "1.2.2";
-  hash = "sha256-kBqNopcHpldU5oD6zoVjPjP84t12QFcbWBSNNgwImKg=";
+  version = "1.2.3";
+  hash = "sha256-hyP85pYtXxucAliilUt9Y2qnrfPeSjeGsYEFJndJWyA=";
   src = fetchFromGitea {
     domain = "git.jakstys.lt";
     owner = "motiejus";
