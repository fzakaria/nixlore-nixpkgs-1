From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authentik,authentik-outposts.ldap: 2024.2.2 -> 2024.2.4
Date: Sat, 06 Jul 2024 13:58:46 +0000
Message-ID: <325048.patch.7536f7bd7e3d@nixpkgs.nixlore.dev>
In-Reply-To: <325048@nixpkgs.nixlore.dev>
References: <325048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325048/commits/7536f7bd7e3df55b188a7dcb4f058d4c11948b20
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 9f8299e985ce..80afd894f6d0 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -11,13 +11,13 @@
 , makeWrapper }:
 
 let
-  version = "2024.2.2";
+  version = "2024.2.4";
 
   src = fetchFromGitHub {
     owner = "goauthentik";
     repo = "authentik";
     rev = "version/${version}";
-    hash = "sha256-2B1RgKY5tpDBdzguEyWqzg15w5x/dLS2ffjbnxbpINs=";
+    hash = "sha256-9iQDhELa5dmwSUGLSVawgOpPUXHqaGBxZu/MKbfc4dk=";
   };
 
   meta = with lib; {
