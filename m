From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.epicstore-api: 0.1.8 -> 0.1.9
Date: Sat, 14 Sep 2024 02:32:22 +0000
Message-ID: <341724.patch.b15aca18da63@nixpkgs.nixlore.dev>
In-Reply-To: <341724@nixpkgs.nixlore.dev>
References: <341724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341724/commits/b15aca18da63aa1873fe6b3b33003e254a5c7c83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/epicstore-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/epicstore-api/default.nix b/pkgs/development/python-modules/epicstore-api/default.nix
index 43d6faec34d9..e31ab47d0495 100644
--- a/pkgs/development/python-modules/epicstore-api/default.nix
+++ b/pkgs/development/python-modules/epicstore-api/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "epicstore-api";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SD4RK";
     repo = "epicstore_api";
     rev = "refs/tags/v_${version}";
-    hash = "sha256-AF2yNb06GShdaMS74pGFdHeM4U6ULdMCPzCyh8gSck0=";
+    hash = "sha256-9Gh9bsNgZx/SinKr7t1dvqrOUP+z4Gs8BFMLYtboFmg=";
   };
 
   build-system = [ setuptools ];
