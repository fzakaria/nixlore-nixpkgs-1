From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] fizz: 2025.01.27.00 -> 2025.02.03.00
Date: Thu, 20 Feb 2025 03:44:30 +0000
Message-ID: <383547.patch.072c37534ba8@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/072c37534ba890c1191c598958cfb0a9bce19dd1
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookincubator/fizz/compare/refs/tags/v2025.01.27.00...v2025.02.03.00

Changelog: https://github.com/facebookincubator/fizz/releases/tag/v2025.02.03.00
---
 pkgs/by-name/fi/fizz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 498061f63041..6d9b9ee9ebce 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fizz";
-  version = "2025.01.27.00";
+  version = "2025.02.03.00";
 
   outputs = [
     "bin"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookincubator";
     repo = "fizz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gt1DaEcpto25dkT6QsGg3jNp8vvAuWJrzCqelknK+IU=";
+    hash = "sha256-czGCQNigLveQu0lvu1Dbamk6Upngr2i3njvLSNKSNj0=";
   };
 
   patches = [
