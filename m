From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.httpcore2: 2.16.2 -> 2.18.1
Date: Sat, 12 Dec 2026 15:19:25 +0000
Message-ID: <601400.patch.203a23ce6a70@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/203a23ce6a70d79e3c94f0eaaca189397bd1afc3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151925.iqPRFhixIZQHMYjaWWPaIz0VxKfG_tbVqwU129_Ws4I@z>

Diff: https://github.com/pydantic/httpx2/compare/v2.16.2...v2.18.1

Changelog: https://github.com/pydantic/httpx2/blob/v2.18.1/src/httpcore2/CHANGELOG.md
---
 pkgs/development/python-modules/httpcore2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpcore2/default.nix b/pkgs/development/python-modules/httpcore2/default.nix
index b85187205c16..a332e2e53d3f 100644
--- a/pkgs/development/python-modules/httpcore2/default.nix
+++ b/pkgs/development/python-modules/httpcore2/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "httpcore2";
-  version = "2.16.2";
+  version = "2.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "httpx2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2wvTzI8E+/QLzlwPKWLqI6uxgGTP6/9Sb2/q4u872tw=";
+    hash = "sha256-ydotOA0Sh+Me/9RHhA3xgFWVvwG1+P+h7T8lLf2ggYs=";
   };
 
   postPatch = ''
