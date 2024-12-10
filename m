From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] kryptor: refactor
Date: Tue, 10 Dec 2024 13:25:10 +0000
Message-ID: <363917.patch.b920af30de85@nixpkgs.nixlore.dev>
In-Reply-To: <363917@nixpkgs.nixlore.dev>
References: <363917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363917/commits/b920af30de85503109890756b171e750da25bca8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc259d48fa5fcb033584d98aa1aad9242b6fe1e1)
---
 pkgs/by-name/kr/kryptor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index bf61ebc10d12..27e0a1946f10 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -12,7 +12,7 @@ buildDotnetModule rec {
   src = fetchFromGitHub {
     owner = "samuel-lucas6";
     repo = "Kryptor";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-BxUmDzmfvRelQDHb5uLcQ2YPL7ClxZNFGm/gQoDK8t8=";
   };
 
@@ -22,7 +22,7 @@ buildDotnetModule rec {
 
   executables = [ "kryptor" ];
 
-  dotnetFlags = [ "-p:IncludeNativeLibrariesForSelfExtract=true" ];
+  dotnetFlags = [ ];
 
   meta = {
     changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/v${version}";
