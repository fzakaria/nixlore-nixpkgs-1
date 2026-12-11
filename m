From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdschema: 0.16.0 -> 0.17.0
Date: Fri, 11 Dec 2026 16:51:30 +0000
Message-ID: <600905.patch.25ef34e8dda4@nixpkgs.nixlore.dev>
In-Reply-To: <600905@nixpkgs.nixlore.dev>
References: <600905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600905/commits/25ef34e8dda4dbfc9ffb7d876487b12d8f7c2b5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdschema/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdschema/package.nix b/pkgs/by-name/md/mdschema/package.nix
index f85ae0f76970..76945a3ab16e 100644
--- a/pkgs/by-name/md/mdschema/package.nix
+++ b/pkgs/by-name/md/mdschema/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "mdschema";
-  version = "0.16.0";
+  version = "0.17.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jackchuka";
     repo = "mdschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T/Ca1eEB8qjBOh4wcLC7BpbUd7f/36BKTRB9jhzOvWc=";
+    hash = "sha256-S+3ccTwzhTXazx6EGF5qsAFHuNKNmNxxhXdPoL+rwvY=";
   };
 
-  vendorHash = "sha256-oi56+F7ElNxwd1l95KA8Awpk6e+bv83E64pqZJ1Qr2g=";
+  vendorHash = "sha256-1aTJ1KYUnJLMnrwvKkH09deE3qJv0wuzGw2tagqBYoo=";
 
   ldflags = [
     "-s"
