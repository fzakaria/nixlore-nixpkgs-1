From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] digiham: fix repo, tag, description
Date: Sat, 22 Feb 2025 18:30:12 +0000
Message-ID: <384311.patch.4088f58a99da@nixpkgs.nixlore.dev>
In-Reply-To: <384311@nixpkgs.nixlore.dev>
References: <384311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384311/commits/4088f58a99da59bea45a3d4f0cdc4b7ddd4aef41
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digiham/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/digiham/package.nix b/pkgs/by-name/di/digiham/package.nix
index 4d42b9bcdd9c..ce97f31ebe2e 100644
--- a/pkgs/by-name/di/digiham/package.nix
+++ b/pkgs/by-name/di/digiham/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "jketterl";
-    repo = finalAttrs.pname;
-    rev = finalAttrs.version;
+    repo = "digiham";
+    tag = finalAttrs.version;
     hash = "sha256-v7qp6Lv94Ec0yzHsc08YDfE5OU54nglosRLWb98yDiQ=";
   };
 
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/jketterl/digiham";
-    description = "tools for decoding digital ham communication";
+    description = "Tools for decoding digital ham communication";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     maintainers = lib.teams.c3d2.members;
