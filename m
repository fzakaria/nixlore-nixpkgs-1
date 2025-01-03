From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] moltenvk: remove code for macOS < 11
Date: Fri, 03 Jan 2025 18:20:17 +0000
Message-ID: <370693.patch.41c903a7dd1c@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693/commits/41c903a7dd1cffdc33bffe6f5e431154baf228c1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moltenvk/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
index 72c59cb3dc91..d758e2915773 100644
--- a/pkgs/by-name/mo/moltenvk/package.nix
+++ b/pkgs/by-name/mo/moltenvk/package.nix
@@ -5,7 +5,6 @@
   fetchpatch2,
   gitUpdater,
   apple-sdk_15,
-  darwinMinVersionHook,
   cereal,
   libcxx,
   glslang,
@@ -31,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     apple-sdk_15
     cereal
-    (darwinMinVersionHook "10.15")
     glslang
     spirv-cross
     spirv-headers
