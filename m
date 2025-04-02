From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] megaglest: add missing libX11
Date: Wed, 02 Apr 2025 14:20:22 +0000
Message-ID: <395499.patch.ec7984cc5dc0@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/ec7984cc5dc06533b75bfbfd743c693001bbc607
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megaglest/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/megaglest/package.nix b/pkgs/by-name/me/megaglest/package.nix
index 642af48e9099..81b2a6b0843e 100644
--- a/pkgs/by-name/me/megaglest/package.nix
+++ b/pkgs/by-name/me/megaglest/package.nix
@@ -117,6 +117,7 @@ stdenv.mkDerivation {
   buildInputs = [
     curl
     SDL2
+    xorg.libX11
     xercesc
     openal
     lua
