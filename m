From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_python: 3.5.0.2 -> 3.5.0.4
Date: Fri, 06 Dec 2024 20:43:38 +0000
Message-ID: <362562.patch.377c79c000f7@nixpkgs.nixlore.dev>
In-Reply-To: <362562@nixpkgs.nixlore.dev>
References: <362562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362562/commits/377c79c000f7e3740a6f9dd3126dc3c1f1151bfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-modules/mod_python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_python/default.nix b/pkgs/servers/http/apache-modules/mod_python/default.nix
index c45da6cdd48f..ba29cad3410e 100644
--- a/pkgs/servers/http/apache-modules/mod_python/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_python/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mod_python";
-  version = "3.5.0.2";
+  version = "3.5.0.4";
 
   src = fetchFromGitHub {
     owner = "grisha";
     repo = "mod_python";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-++yHNKVe1u3w47DaB0zvYyuTrBcQdmuDm22areAeejs=";
+    hash = "sha256-bZ0w61+0If70KD3UW24JllY6vD0vQX2C7FssYG1YLPI=";
   };
 
   patches = [ ./install.patch ];
