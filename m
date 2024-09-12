From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejus@jakstys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [undocker] 1.2.2 -> 1.2.3
Date: Thu, 12 Sep 2024 11:25:57 +0000
Message-ID: <341364.patch.6fb334ee4e64@nixpkgs.nixlore.dev>
In-Reply-To: <341364@nixpkgs.nixlore.dev>
References: <341364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341364/commits/6fb334ee4e64517dd0eb2b64d90cda6621f16303
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/undocker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/undocker/default.nix b/pkgs/tools/misc/undocker/default.nix
index fb52e019ffbc..0cc9deb74df3 100644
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
