From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] python3Packages.google-auth: 2.38.0 -> 2.40.1
Date: Sun, 18 May 2025 03:08:29 +0000
Message-ID: <408226.patch.38fb11dc4061@nixpkgs.nixlore.dev>
In-Reply-To: <408226@nixpkgs.nixlore.dev>
References: <408226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408226/commits/38fb11dc40613130408097a88e2c181285b1efb3
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

latest: https://github.com/googleapis/google-auth-library-python/releases/tag/v2.40.1

diff: https://github.com/googleapis/google-auth-library-python/compare/v2.38.0...v2.40.1
---
 pkgs/development/python-modules/google-auth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index 5f53cf7c720e..17b9db2b0da8 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "google-auth";
-  version = "2.38.0";
+  version = "2.40.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-auth-library-python";
     tag = "v${version}";
-    hash = "sha256-XmAKlzld2a6dFag/49zmhXMS5WDnoDZKqkjmzLb+ZN0=";
+    hash = "sha256-t+KgDFLeiCwmXAfrv+qyrNNa1H1v5U34rURIArjmt94=";
   };
 
   build-system = [ setuptools ];
