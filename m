From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] folly: 2025.01.06.00 -> 2025.02.03.00
Date: Sun, 09 Feb 2025 17:41:17 +0000
Message-ID: <380680.patch.9f438130dd2a@nixpkgs.nixlore.dev>
In-Reply-To: <380680@nixpkgs.nixlore.dev>
References: <380680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380680/commits/9f438130dd2ad5c550155d14937ba92f123ceb69
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/folly/compare/refs/tags/v2025.01.06.00...v2025.02.03.00
---
 pkgs/by-name/fo/folly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 0ee9b228d6ea..4e7022ba3fbb 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -40,7 +40,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "folly";
-  version = "2025.01.06.00";
+  version = "2025.02.03.00";
 
   # split outputs to reduce downstream closure sizes
   outputs = [
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "folly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GxHOs6jfjiKQWWFs03O/sI92OvpPsf+Xilnawb8Nygs=";
+    hash = "sha256-OuMbxZ9sl9KPDHFae503R0AqzDYFdyuaGK1BospRtfs=";
   };
 
   nativeBuildInputs = [
