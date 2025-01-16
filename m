From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.laces: 0.1.1 -> 0.1.2
Date: Thu, 16 Jan 2025 11:39:27 +0000
Message-ID: <374283.patch.703c51a6223c@nixpkgs.nixlore.dev>
In-Reply-To: <374283@nixpkgs.nixlore.dev>
References: <374283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374283/commits/703c51a6223cc3dbb2b35e18c7772e278d56fd42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/laces/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/laces/default.nix b/pkgs/development/python-modules/laces/default.nix
index 9f5c74af8329..3c802209cd34 100644
--- a/pkgs/development/python-modules/laces/default.nix
+++ b/pkgs/development/python-modules/laces/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "laces";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tbrlpld";
     repo = "laces";
-    rev = "v${version}";
-    hash = "sha256-N3UUJomlihdM+6w9jmn9t10Q2meIqEOjW/rf3ZLrD78=";
+    tag = "v${version}";
+    hash = "sha256-ELpPq7pqcLfAqUuHh8NOAOOiGPDImTFsA7WUHvVfMiI=";
   };
 
   nativeBuildInputs = [ flit-core ];
