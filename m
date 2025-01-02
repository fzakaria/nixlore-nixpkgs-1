From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] banana-vera: bump python to 3.11
Date: Thu, 02 Jan 2025 14:25:38 +0000
Message-ID: <370251.patch.b3bc76f9d560@nixpkgs.nixlore.dev>
In-Reply-To: <370251@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251/commits/b3bc76f9d560ea360aef0502d29dcea8a69d9c4e
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banana-vera/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/banana-vera/package.nix b/pkgs/by-name/ba/banana-vera/package.nix
index cb977f63fde4..40a9963a8e7b 100644
--- a/pkgs/by-name/ba/banana-vera/package.nix
+++ b/pkgs/by-name/ba/banana-vera/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  python310,
+  python311,
   tcl,
 }:
 
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
-    python310
-    python310.pkgs.boost-python
+    python311
+    python311.pkgs.boost-python
     tcl
   ];
 
