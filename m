From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.147.9 -> 0.148.1
Date: Sat, 12 Jul 2025 15:28:37 +0000
Message-ID: <424628.patch.ca05214e7352@nixpkgs.nixlore.dev>
In-Reply-To: <424628@nixpkgs.nixlore.dev>
References: <424628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424628/commits/ca05214e73522fd2c9b739fc4800d539d5ceadb4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gohugoio/hugo/releases/tag/v0.148.0
https://github.com/gohugoio/hugo/releases/tag/v0.148.1

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 7e5fcefabac6..d73afb063612 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "hugo";
-  version = "0.147.9";
+  version = "0.148.1";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rTEtllENG33jAAgROjQrOjd4FKpe8uYAi3VLMII71SM=";
+    hash = "sha256-EGga3tSaq+95s+3iamiCZ0qfdLE6Nw3hhZ7t54OIRjU=";
   };
 
-  vendorHash = "sha256-lSTSzQFR1JpGb8iYWyL/UM0W/AmFvFAcvi3+pJAJOws=";
+  vendorHash = "sha256-vckvhw1kpcI2SXSNjUR6u5o21qz9ZcWw+namDglpwxc=";
 
   checkFlags =
     let
