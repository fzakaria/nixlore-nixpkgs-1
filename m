From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyheos: 1.0.3 -> 1.0.4
Date: Sat, 22 Mar 2025 16:38:40 +0000
Message-ID: <392147.patch.80cac3db5937@nixpkgs.nixlore.dev>
In-Reply-To: <392147@nixpkgs.nixlore.dev>
References: <392147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392147/commits/80cac3db5937ec8e54f2e0980efe1a861113e2ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andrewsayre/pyheos/compare/refs/tags/1.0.3...1.0.4

Changelog: https://github.com/andrewsayre/pyheos/releases/tag/1.0.4
---
 pkgs/development/python-modules/pyheos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyheos/default.nix b/pkgs/development/python-modules/pyheos/default.nix
index 1989faadbb51..b1511a9ced1c 100644
--- a/pkgs/development/python-modules/pyheos/default.nix
+++ b/pkgs/development/python-modules/pyheos/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyheos";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andrewsayre";
     repo = "pyheos";
     tag = version;
-    hash = "sha256-1Jv1889RSjuediG5RGRcNdr1OmlOhpzqodgjnNmE2RY=";
+    hash = "sha256-sVh0mxhC0v1xtov4UNPMXGgYgMMTLZJaai11AOCMdiU=";
   };
 
   build-system = [ setuptools ];
