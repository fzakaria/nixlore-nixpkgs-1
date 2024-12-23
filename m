From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartridges: 2.10.1 -> 2.11 (#367317)
Date: Mon, 23 Dec 2024 01:39:40 +0000
Message-ID: <367518.patch.5fec918de9d4@nixpkgs.nixlore.dev>
In-Reply-To: <367518@nixpkgs.nixlore.dev>
References: <367518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367518/commits/5fec918de9d4b091ea6398d57d98d29687986e6a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e2d2ac845536f91fd8bbc118bc5c7630b272d6d)
---
 pkgs/by-name/ca/cartridges/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index dcf191f9cc7b..0d9e8adcc676 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cartridges";
-  version = "2.10.1";
+  version = "2.11";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "kra-mo";
     repo = "cartridges";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-uwU0jW5+33hiqpuG83r0GVfANl6ltDLa3s4s0IJHRoQ=";
+    tag = "v${version}";
+    hash = "sha256-6v/R83eYq993epcAkcf9jyNakKuGmSsGXrQYQMro6nI=";
   };
 
   strictDeps = true;
