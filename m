From: "Kourosh Tafreshi" <kourosh.tafreshi@coolbet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] waybar: 0.9.23 -> 0.9.24
Date: Fri, 03 Nov 2023 14:32:43 +0000
Message-ID: <265240.patch.971497afbf19@nixpkgs.nixlore.dev>
In-Reply-To: <265240@nixpkgs.nixlore.dev>
References: <265240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265240/commits/971497afbf195639fd002d371381b7cdb863913b
X-GitHub-Login: ktaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waybar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index d02bd6f0942f..e82e7a266fb7 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -74,13 +74,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "waybar";
-  version = "0.9.23";
+  version = "0.9.24";
 
   src = fetchFromGitHub {
     owner = "Alexays";
     repo = "Waybar";
     rev = finalAttrs.version;
-    hash = "sha256-MYOnEqoIN74rw/+DdTLdZXG8JmF70j5hPXhahfp32m0=";
+    hash = "sha256-JhLKGzqZ8akWcyHTav2TGcGmXk9dy9Xj4+/oFCPeNU0=";
   };
 
   postUnpack = lib.optional cavaSupport ''
