From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] grandperspective: 3.4.2 -> 3.5.1
Date: Fri, 27 Dec 2024 18:21:13 +0000
Message-ID: <368605.patch.f6d6becd5765@nixpkgs.nixlore.dev>
In-Reply-To: <368605@nixpkgs.nixlore.dev>
References: <368605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368605/commits/f6d6becd5765eed64f338f33cc79b37480402085
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grandperspective/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grandperspective/package.nix b/pkgs/by-name/gr/grandperspective/package.nix
index 3c56cfb8bb29..b444e18b4ef6 100644
--- a/pkgs/by-name/gr/grandperspective/package.nix
+++ b/pkgs/by-name/gr/grandperspective/package.nix
@@ -7,7 +7,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.4.2";
+  version = "3.5.1";
   pname = "grandperspective";
 
   src = fetchurl {
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     url = "mirror://sourceforge/grandperspectiv/GrandPerspective-${
       lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }.dmg";
-    hash = "sha256-ZgyBeQCoixLGCFS8+UFoMilvtswplEC8MzK3BE4ocDg=";
+    hash = "sha256-ZD6XUtsbwxHe3MYdCH9I/pYBCGgilPhhbYQChr0wCj4=";
   };
 
   sourceRoot = "GrandPerspective.app";
