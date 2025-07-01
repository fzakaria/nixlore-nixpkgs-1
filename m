From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] bruno: 2.3.0 -> 2.4.0
Date: Tue, 01 Jul 2025 18:40:20 +0000
Message-ID: <421577.patch.af3a0c32f67d@nixpkgs.nixlore.dev>
In-Reply-To: <421577@nixpkgs.nixlore.dev>
References: <421577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421577/commits/af3a0c32f67d1bb1bebaf6437048f90e7137f7a1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1014f7e9b3e5803c40210b50186108ba375cef36)
---
 pkgs/by-name/br/bruno/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index affbae8974e5..690601abe917 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -19,13 +19,13 @@
 
 buildNpmPackage rec {
   pname = "bruno";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "usebruno";
     repo = "bruno";
     tag = "v${version}";
-    hash = "sha256-ch8xqa4XZJvK6HDrDidgL+z8E9rezDkAqcpgBRy4E9E=";
+    hash = "sha256-fE4WwgdwTB4s8NYQclUeDWJ132HJO0/3Hmesp9yvzGg=";
 
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/package-lock.json
