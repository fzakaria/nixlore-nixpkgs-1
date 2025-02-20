From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] adminerneo: expose indexPHP to be used by similar packages
Date: Thu, 20 Feb 2025 08:33:33 +0000
Message-ID: <383598.patch.8beb9808fc03@nixpkgs.nixlore.dev>
In-Reply-To: <383598@nixpkgs.nixlore.dev>
References: <383598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383598/commits/8beb9808fc03fdfef2a010161b2ae6486f2b2d0e
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adminerneo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ad/adminerneo/package.nix b/pkgs/by-name/ad/adminerneo/package.nix
index 3e63c6c1a3a3..86ff8a298b1e 100644
--- a/pkgs/by-name/ad/adminerneo/package.nix
+++ b/pkgs/by-name/ad/adminerneo/package.nix
@@ -58,6 +58,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    indexPHP = ./index.php;
   };
 
   meta = {
