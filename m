From: "Michael Fortunato" <Michael.N.Fortunato@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump typstyle to 0.13.4
Date: Thu, 01 May 2025 13:58:31 +0000
Message-ID: <403317.patch.cd6ca813b4e3@nixpkgs.nixlore.dev>
In-Reply-To: <403317@nixpkgs.nixlore.dev>
References: <403317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403317/commits/cd6ca813b4e3bad7fcc780546acc1de0dca4523b
X-GitHub-Login: michaelfortunato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typstyle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
index 8eeaf3f2cd73..fd45a94a5bef 100644
--- a/pkgs/by-name/ty/typstyle/package.nix
+++ b/pkgs/by-name/ty/typstyle/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typstyle";
-  version = "0.13.3";
+  version = "0.13.4";
 
   src = fetchFromGitHub {
     owner = "Enter-tainer";
