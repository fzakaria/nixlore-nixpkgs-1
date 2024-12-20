From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-cli: move to new darwin pattern
Date: Fri, 20 Dec 2024 15:25:40 +0000
Message-ID: <366849.patch.608108dcb6ff@nixpkgs.nixlore.dev>
In-Reply-To: <366849@nixpkgs.nixlore.dev>
References: <366849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366849/commits/608108dcb6ff0eaff9364d266dc4f16a3da65437
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index 26b8ae377cb9..2d9d5c7632a8 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -36,6 +36,7 @@ rustPlatform.buildRustPackage {
 
   env = {
     RUSTONIG_SYSTEM_LIBONIG = true;
+    BUILD_TYPE = "nixpkgs";
   };
 
   meta = {
