From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.translation-finder: 2.19 -> 2.22
Date: Tue, 24 Jun 2025 12:43:26 +0000
Message-ID: <419550.patch.06814b0fab72@nixpkgs.nixlore.dev>
In-Reply-To: <419550@nixpkgs.nixlore.dev>
References: <419550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419550/commits/06814b0fab72142a741d72397a912c98eaeb73a6
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WeblateOrg/translation-finder/compare/refs/tags/2.19...refs/tags/2.22

Changelog: https://github.com/WeblateOrg/translation-finder/blob/2.22/CHANGES.rst
---
 .../development/python-modules/translation-finder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix
index bb9df2e38cf5..3135b9837d18 100644
--- a/pkgs/development/python-modules/translation-finder/default.nix
+++ b/pkgs/development/python-modules/translation-finder/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "translation-finder";
-  version = "2.19";
+  version = "2.22";
 
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "WeblateOrg";
     repo = "translation-finder";
     tag = version;
-    hash = "sha256-Hc1KxmzlFqCLHSAgFF8cgxH0dTdUnBV/2T2ZkfzVvSw=";
+    hash = "sha256-1OQCSWsslJVuBjBsasWGMIpt/k8ey4nKLfbIS5LlCw4=";
   };
 
   build-system = [ setuptools ];
