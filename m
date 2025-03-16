From: "Reputable2722" <153411261+Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keet: 2.2.0 -> 2.4.1
Date: Sun, 16 Mar 2025 09:55:56 +0000
Message-ID: <390339.patch.18bdb5cd493b@nixpkgs.nixlore.dev>
In-Reply-To: <390339@nixpkgs.nixlore.dev>
References: <390339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390339/commits/18bdb5cd493b12e3ac50a3d312d92fb64f2b5ca9
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Reputable2722 <153411261+Reputable2772@users.noreply.github.com>
---
 pkgs/by-name/ke/keet/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keet/package.nix b/pkgs/by-name/ke/keet/package.nix
index 49f8bb2b82d8..179a8207e52d 100644
--- a/pkgs/by-name/ke/keet/package.nix
+++ b/pkgs/by-name/ke/keet/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "keet";
-  version = "2.2.0";
+  version = "2.4.1";
 
   src = fetchzip {
     url = "https://keet.io/downloads/${version}/Keet-x64.tar.gz";
-    hash = "sha256-Sd2aCUvgxdbCb8MtWMcznX2efmL1h9wLT29GG7t3Gzc=";
+    hash = "sha256-Csr9M9t2brwfK0B8ldXgUQXX6lPH8z2QSkcBgCYSvaE=";
   };
 
   appimageContents = appimageTools.extract {
@@ -26,6 +26,7 @@ appimageTools.wrapType2 {
   extraPkgs =
     pkgs: with pkgs; [
       gtk4
+      graphene
     ];
 
   extraInstallCommands = ''
