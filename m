From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.alex: 0.2.2 -> 0.2.3
Date: Sun, 17 Nov 2024 01:56:13 +0000
Message-ID: <356617.patch.0ddb6fe07899@nixpkgs.nixlore.dev>
In-Reply-To: <356617@nixpkgs.nixlore.dev>
References: <356617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356617/commits/0ddb6fe07899c235d0cfbb2497877596ed93ccfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 6d2cd33577bd..4af80bbc3ce8 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -45,12 +45,12 @@ in
 {
   alex = buildStyle rec {
     name = "alex";
-    version = "0.2.2";
+    version = "0.2.3";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "alex";
       rev = "v${version}";
-      hash = "sha256-mfeMa+KlkqwyS+h+oo5p5+P2bsmZ0BOph2nbQiaoNqM=";
+      hash = "sha256-p0CQg6ZLusSKr57SugwlnoDEoPNVY3UIM8rHHxOL2l0=";
     };
     meta = {
       description = "Vale-compatible implementation of the guidelines enforced by the alex linter";
