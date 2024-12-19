From: "David Flanagan" <david@rawkode.dev>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_runme:_3.8.3_=E2=86=92_3.10.2?=
Date: Thu, 19 Dec 2024 11:46:53 +0000
Message-ID: <366511.patch.09f22c76794f@nixpkgs.nixlore.dev>
In-Reply-To: <366511@nixpkgs.nixlore.dev>
References: <366511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366511/commits/09f22c76794f56ebed5d539d4626a0eb10f9ff82
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stateful/runme/compare/v3.8.3...v3.10.2
---
 pkgs/by-name/ru/runme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runme/package.nix b/pkgs/by-name/ru/runme/package.nix
index c99a6645227a..3ee9d1682f33 100644
--- a/pkgs/by-name/ru/runme/package.nix
+++ b/pkgs/by-name/ru/runme/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule rec {
   pname = "runme";
-  version = "3.8.3";
+  version = "3.10.2";
 
   src = fetchFromGitHub {
     owner = "stateful";
     repo = "runme";
     rev = "v${version}";
-    hash = "sha256-AnGh1Kg3CV4UkEwZ81QMeIf9whdeCglmCbfp8DC6N30=";
+    hash = "sha256-KOEifQZVogw/3jPhm167YIM8PSGIwRhebDua5wRm0ZY=";
   };
 
   vendorHash = "sha256-qOM66jiSjAU5e6eGrM8kgJxWJzxwgHpLadx5pTjNFOs=";
