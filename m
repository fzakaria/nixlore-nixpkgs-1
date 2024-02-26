From: "ironicbadger" <alexktz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mergerfs: 2.40.0 -> 2.40.1
Date: Mon, 26 Feb 2024 18:43:22 +0000
Message-ID: <291634.patch.d69d4b742e0e@nixpkgs.nixlore.dev>
In-Reply-To: <291634@nixpkgs.nixlore.dev>
References: <291634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291634/commits/d69d4b742e0ea3c70d844e3587cce074fa2c497a
X-GitHub-Login: ironicbadger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mergerfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/mergerfs/default.nix b/pkgs/tools/filesystems/mergerfs/default.nix
index 83f2ce32c176..1ff360bc3399 100644
--- a/pkgs/tools/filesystems/mergerfs/default.nix
+++ b/pkgs/tools/filesystems/mergerfs/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mergerfs";
-  version = "2.40.0";
+  version = "2.40.1";
 
   src = fetchFromGitHub {
     owner = "trapexit";
     repo = pname;
     rev = version;
-    sha256 = "sha256-3iMFobefP0vF8Ywt0KpS6ZhH+T1GSQu0GzV4A78FmaY=";
+    sha256 = "sha256-EeAgDkm8WyD9OCM8/tHydp/slDGPwCAljeOrUCIWAqQ=";
   };
 
   nativeBuildInputs = [
