From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.open-meteo: 0.3.1 -> 0.3.2
Date: Fri, 13 Dec 2024 12:20:37 +0000
Message-ID: <364892.patch.87c34ca47a48@nixpkgs.nixlore.dev>
In-Reply-To: <364892@nixpkgs.nixlore.dev>
References: <364892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364892/commits/87c34ca47a48daeb13335de4dbc10e0a143a9ea5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-open-meteo/compare/v0.3.1...v0.3.2

Changelog: https://github.com/frenck/python-open-meteo/releases/tag/v0.3.2
---
 pkgs/development/python-modules/open-meteo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/open-meteo/default.nix b/pkgs/development/python-modules/open-meteo/default.nix
index 1e62aef80a26..cab5d956effd 100644
--- a/pkgs/development/python-modules/open-meteo/default.nix
+++ b/pkgs/development/python-modules/open-meteo/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "open-meteo";
-  version = "0.3.1";
+  version = "0.3.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.11";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "frenck";
     repo = "python-open-meteo";
     rev = "v${version}";
-    hash = "sha256-IB+dfQ4bb4dMYYQUVH9YbP3arvfgt4SooPlOKP3AVI8=";
+    hash = "sha256-PddQyCCYbI9DjTvlJ4F3IQB6VichwcNhC04DJMULYZM=";
   };
 
   postPatch = ''
