From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyspnego: 0.12.4 -> 0.13.0
Date: Sat, 12 Dec 2026 09:51:24 +0000
Message-ID: <601223.patch.793458d0dbb0@nixpkgs.nixlore.dev>
In-Reply-To: <601223@nixpkgs.nixlore.dev>
References: <601223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601223/commits/793458d0dbb059ed90b425f0c5477dad0c554815
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jborean93/pyspnego/compare/v0.12.4...v0.13.0

Changelog: https://github.com/jborean93/pyspnego/blob/v0.13.0/CHANGELOG.md
---
 pkgs/development/python-modules/pyspnego/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
index 4ccfb000bdc9..cb3b99cca898 100644
--- a/pkgs/development/python-modules/pyspnego/default.nix
+++ b/pkgs/development/python-modules/pyspnego/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyspnego";
-  version = "0.12.4";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jborean93";
     repo = "pyspnego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8DHU/4IWwYV71vkhESRf5YLz1WEdZktUEcxxOsFjS9g=";
+    hash = "sha256-p6rUf8IZTMaP7p2i4Rpk7viu8r+zNECRJqVC8ZcU2BQ=";
   };
 
   build-system = [ setuptools ];
