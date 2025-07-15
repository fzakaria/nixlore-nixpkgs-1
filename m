From: "Anton Plotnikov" <plotnikovanton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.18.5-Beta -> 0.19.0-Beta
Date: Tue, 15 Jul 2025 14:52:35 +0000
Message-ID: <425461.patch.2260c0de9fc8@nixpkgs.nixlore.dev>
In-Reply-To: <425461@nixpkgs.nixlore.dev>
References: <425461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425461/commits/2260c0de9fc88459e28a5f1a132c3f4fe98be721
X-GitHub-Login: pltanton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 1731a4a66d9a..b4f69227957f 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.18.5-Beta";
+  version = "0.19.0-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-rF4emnLNVE1fFlxExliN7clSBocBrPwQOwBqRtX9Q4o=";
+    sha256 = "sha256-Sq9Y/g3pR/G4546PXX9ROOi+m6zSNkl9VEU0pY9ykEc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
