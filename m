From: "Kevin Rudde" <k.rudde@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.18.4-Beta -> 0.18.5-Beta
Date: Sun, 04 May 2025 13:51:19 +0000
Message-ID: <404122.patch.ff6b86b23e94@nixpkgs.nixlore.dev>
In-Reply-To: <404122@nixpkgs.nixlore.dev>
References: <404122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404122/commits/ff6b86b23e94f4e72561143b1dbb3bbad03fa875
X-GitHub-Login: kevinrudde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 046856fadf93..1731a4a66d9a 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.18.4-Beta";
+  version = "0.18.5-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-TjVxq1HS/gdGi32noj7i1P6e9lXKNtBoO373Cesnwks=";
+    sha256 = "sha256-rF4emnLNVE1fFlxExliN7clSBocBrPwQOwBqRtX9Q4o=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
