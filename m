From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcurl: 2025.04.20 -> 2025.05.26
Date: Thu, 29 May 2025 06:52:59 +0000
Message-ID: <411983.patch.0d02df2c0d90@nixpkgs.nixlore.dev>
In-Reply-To: <411983@nixpkgs.nixlore.dev>
References: <411983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411983/commits/0d02df2c0d908bfc2b7e34395de4ad9df7fbc71c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcurl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
index 55615ea97964..630f2072f970 100644
--- a/pkgs/by-name/wc/wcurl/package.nix
+++ b/pkgs/by-name/wc/wcurl/package.nix
@@ -13,13 +13,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wcurl";
-  version = "2025.04.20";
+  version = "2025.05.26";
 
   src = fetchFromGitHub {
     owner = "curl";
     repo = "wcurl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6ZW1VTtggp72vDgOAnieWK68ITU+E5x0gV2N2IJ5JDQ=";
+    hash = "sha256-YeH+K+P+3iJ4v9et/B1PBi9nAr9L2xaYoMfSMP9ar9c=";
   };
 
   strictDeps = true;
