From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tartufo: 5.0.1 -> 5.0.2
Date: Sat, 19 Oct 2024 19:17:53 +0000
Message-ID: <349844.patch.fc857b618b22@nixpkgs.nixlore.dev>
In-Reply-To: <349844@nixpkgs.nixlore.dev>
References: <349844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349844/commits/fc857b618b22329b8a6172e8d054e1ffb48f429a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/godaddy/tartufo/compare/refs/tags/v5.0.1...v5.0.2

Changelog: https://github.com/godaddy/tartufo/blob/refs/tags/v5.0.2/CHANGELOG.md
---
 pkgs/by-name/ta/tartufo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tartufo/package.nix b/pkgs/by-name/ta/tartufo/package.nix
index 1ee23cf2516c..92cd656bd7e0 100644
--- a/pkgs/by-name/ta/tartufo/package.nix
+++ b/pkgs/by-name/ta/tartufo/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "tartufo";
-  version = "5.0.1";
+  version = "5.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "godaddy";
     repo = "tartufo";
     rev = "refs/tags/v${version}";
-    hash = "sha256-mwwenmSCxnzD2DLf1a/dsQjwJ2GetMgRGj/noqWJ/E0=";
+    hash = "sha256-s7gqGvOnie7lGlpW3wfd8igWfowxwg9mftRjiHnvedc=";
   };
 
   pythonRelaxDeps = [ "tomlkit" ];
