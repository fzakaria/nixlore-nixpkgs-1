From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyaml-env: 1.2.1 -> 1.2.2
Date: Thu, 16 Jan 2025 23:50:25 +0000
Message-ID: <374403.patch.30c2792e3240@nixpkgs.nixlore.dev>
In-Reply-To: <374403@nixpkgs.nixlore.dev>
References: <374403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374403/commits/30c2792e3240011590d39826f91a79114c7bf032
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyaml-env/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyaml-env/default.nix b/pkgs/development/python-modules/pyaml-env/default.nix
index 1b962fad67d3..e42432c92d00 100644
--- a/pkgs/development/python-modules/pyaml-env/default.nix
+++ b/pkgs/development/python-modules/pyaml-env/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyaml-env";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkaranasou";
     repo = "pyaml_env";
     tag = "v${version}";
-    hash = "sha256-xSu+dksSVugShJwOqedXBrXIKaH0G5JAsynauOuP3OA=";
+    hash = "sha256-Mp5Zn2JA6j/OTkPCRggNdqdWkrUYyYHMVK6hy/EI0I8=";
   };
 
   build-system = [ setuptools ];
