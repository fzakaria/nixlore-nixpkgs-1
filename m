From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unparam: 0-unstable-2024-05-28 -> 0-unstable-2025-03-01
Date: Mon, 10 Mar 2025 20:27:04 +0000
Message-ID: <388801.patch.9f8e3a12baf6@nixpkgs.nixlore.dev>
In-Reply-To: <388801@nixpkgs.nixlore.dev>
References: <388801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388801/commits/9f8e3a12baf61d6987fc45aacee3e4c639d1bd37
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes build after the Go 1.24 upgrade in staging-next: https://hydra.nixos.org/build/291869108/nixlog/3/tail
---
 pkgs/by-name/un/unparam/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/un/unparam/package.nix b/pkgs/by-name/un/unparam/package.nix
index 2f36ffff605c..f3c39840e674 100644
--- a/pkgs/by-name/un/unparam/package.nix
+++ b/pkgs/by-name/un/unparam/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "unparam";
-  version = "0-unstable-2024-05-28";
+  version = "0-unstable-2025-03-01";
 
   src = fetchFromGitHub {
     owner = "mvdan";
     repo = "unparam";
-    rev = "8a5130ca722ffad18c95cc467b561f1668b9b0d2";
-    hash = "sha256-CYCXTriGUd4bNY6ZPfkX4puE1imcqYHnX1SXVdnXPGM=";
+    rev = "0df0534333a487d07b143c1b2c2e0046671d2d63";
+    hash = "sha256-k/BgHvjB3fXz4CWTHRFja/EiGlof/c80jhRb91FaINs=";
   };
 
-  vendorHash = "sha256-2lNC4V1WQkJdkagIlBu6tj4SA4KJKstHXc+B4emKu6s=";
+  vendorHash = "sha256-Q7q0NZgofxChaSpYL5dS4NDadwfrXlLtkG/F7tGJuhA=";
 
   subPackages = [ "." ];
 
