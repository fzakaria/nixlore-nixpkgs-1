From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/41] azure-cli: 2.93.0 -> 2.94.1
Date: Fri, 11 Dec 2026 20:45:44 +0000
Message-ID: <601023.patch.b735bf21ffe6@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/b735bf21ffe66e69fd250b55f2662bfaf9cc2c14
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index afb1c2ac88ce..f0b6c89b32b0 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -26,14 +26,14 @@
 }:
 
 let
-  version = "2.93.0";
+  version = "2.94.1";
 
   src = fetchFromGitHub {
     name = "azure-cli-${version}-src";
     owner = "Azure";
     repo = "azure-cli";
     tag = "azure-cli-${version}";
-    hash = "sha256-5pPhppFk3SCGOxcAATH5p23rLuH5j83x/nbHh/Gbr8g=";
+    hash = "sha256-y4oFglykuQruiJGxqZyiQ+q6WO+WQrlCpsR8ZSQ9YFs=";
   };
 
   # put packages that needs to be overridden in the py package scope
