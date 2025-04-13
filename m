From: "Julia Mertz" <info@juliamertz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aerospace: 0.17.1-Beta -> 0.18.1-Beta
Date: Sun, 13 Apr 2025 19:12:53 +0000
Message-ID: <398427.patch.a52ef9a0c860@nixpkgs.nixlore.dev>
In-Reply-To: <398427@nixpkgs.nixlore.dev>
References: <398427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398427/commits/a52ef9a0c8606a7b898fd9ce562f0fe6ff2d5cde
X-GitHub-Login: juliamertz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index a151e3890841..81284f84c0e9 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.17.1-Beta";
+  version = "0.18.1-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-IMU0s57dpes7Vm2Wv191LwkRgiF+ZIqNWHzrl4a1Pm0=";
+    sha256 = "sha256-46vSv/Hj36zF/WfZIBGBjGfC2683zFlYdlO9fc8BeHc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
