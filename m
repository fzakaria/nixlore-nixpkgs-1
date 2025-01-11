From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.smhi-pkg: 1.0.18 -> 1.0.19
Date: Sat, 11 Jan 2025 09:29:57 +0000
Message-ID: <372883.patch.b1bea33af45e@nixpkgs.nixlore.dev>
In-Reply-To: <372883@nixpkgs.nixlore.dev>
References: <372883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372883/commits/b1bea33af45e05513b579a011b52a938253e4b09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joysoftware/pypi_smhi/compare/refs/tags/1.0.18...1.0.19

Changelog: https://github.com/joysoftware/pypi_smhi/releases/tag/1.0.19
---
 pkgs/development/python-modules/smhi-pkg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smhi-pkg/default.nix b/pkgs/development/python-modules/smhi-pkg/default.nix
index 4cc8be07879d..a234026958f1 100644
--- a/pkgs/development/python-modules/smhi-pkg/default.nix
+++ b/pkgs/development/python-modules/smhi-pkg/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "smhi-pkg";
-  version = "1.0.18";
+  version = "1.0.19";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "joysoftware";
     repo = "pypi_smhi";
     tag = version;
-    hash = "sha256-ygjlUEQpyHjIO1QLB+MrijWQr84v3v+RdlcRwi9H/cs=";
+    hash = "sha256-8jx2lDBXflnt/Ou+7rnetPEnvpsJ72OWenw8lct+u3M=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
