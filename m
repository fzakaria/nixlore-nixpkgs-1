From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stenc: 2.0.0 -> 2.0.0_rc
Date: Tue, 14 Jan 2025 22:53:05 +0000
Message-ID: <373877.patch.a00e6af96d4b@nixpkgs.nixlore.dev>
In-Reply-To: <373877@nixpkgs.nixlore.dev>
References: <373877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373877/commits/a00e6af96d4b12c7afbb784e0fb3ba34760ab3e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stenc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stenc/package.nix b/pkgs/by-name/st/stenc/package.nix
index 58c82ca15e54..6d65c98f9672 100644
--- a/pkgs/by-name/st/stenc/package.nix
+++ b/pkgs/by-name/st/stenc/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "stenc";
-  version = "2.0.0";
+  version = "2.0.0_rc";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     owner = "scsitape";
     repo = "stenc";
     tag = version;
-    sha256 = "sha256-L0g285H8bf3g+HDYUDRWBZMOBCnWz3Vm38Ijttu404U=";
+    sha256 = "sha256-oecFM/8q3m3dQpEn5LmqNhAoh/WR1B00NrPXSyJBRGs=";
   };
 
   nativeBuildInputs = [
