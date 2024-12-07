From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvbi: 0.2.42-unstable-2024-11-29 -> 0.2.43
Date: Sat, 07 Dec 2024 06:25:23 +0000
Message-ID: <362711.patch.323024eee23a@nixpkgs.nixlore.dev>
In-Reply-To: <362711@nixpkgs.nixlore.dev>
References: <362711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362711/commits/323024eee23a9c87b091531d30575c6bd761ea24
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/zapping-vbi/zvbi/compare/v0.2.42...v0.2.43
---
 pkgs/by-name/zv/zvbi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 97c4c54c7dab..d645c1260017 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zvbi";
-  version = "0.2.42-unstable-2024-11-29";
+  version = "0.2.43";
 
   src = fetchFromGitHub {
     owner = "zapping-vbi";
     repo = "zvbi";
-    rev = "f3aca6cb9eaf2b4f1fd28e94563db4773b98dfca";
-    hash = "sha256-SG+MXauK4bZ1IMxklVt5R2y864Zs3MjGtpfN4np7xiE=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Pj37lJSa1spjC/xrf+yu/ecFCuajb8ingszp6ib2WC8=";
   };
 
   nativeBuildInputs = [
