From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-lsp-server: 1.12.1 -> 1.12.2
Date: Fri, 07 Feb 2025 23:44:37 +0000
Message-ID: <380229.patch.cb467f0e1f32@nixpkgs.nixlore.dev>
In-Reply-To: <380229@nixpkgs.nixlore.dev>
References: <380229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380229/commits/cb467f0e1f3219ebf9e6e12bebe4b32c69481e09
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-lsp/python-lsp-server/compare/refs/tags/v1.12.1...v1.12.2

Changelog: https://github.com/python-lsp/python-lsp-server/blob/v1.12.2/CHANGELOG.md
---
 pkgs/development/python-modules/python-lsp-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
index e3b81e6f8103..b670eb569231 100644
--- a/pkgs/development/python-modules/python-lsp-server/default.nix
+++ b/pkgs/development/python-modules/python-lsp-server/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage rec {
   pname = "python-lsp-server";
-  version = "1.12.1";
+  version = "1.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-lsp";
     repo = "python-lsp-server";
     tag = "v${version}";
-    hash = "sha256-1jWui48QmnTw18Dvl24lgxsUkm0/mxyjIZP6+ScjGY4=";
+    hash = "sha256-tdhYLAXs1Yf3DqCzf/pLOlJvr/zYRkSlAF6hsavSu+A=";
   };
 
   pythonRelaxDeps = [
