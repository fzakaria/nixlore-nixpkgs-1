From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.hdate: 1.1.1 -> 1.1.2
Date: Sat, 14 Jun 2025 07:32:32 +0000
Message-ID: <416623.patch.9482aa342cc1@nixpkgs.nixlore.dev>
In-Reply-To: <416623@nixpkgs.nixlore.dev>
References: <416623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416623/commits/9482aa342cc19c5524296a4e4e549ee1f8e50453
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-libhdate/py-libhdate/compare/refs/tags/v1.1.1...refs/tags/v1.1.2

Changelog: https://github.com/py-libhdate/py-libhdate/blob/v1.1.2/CHANGELOG.md
---
 pkgs/development/python-modules/hdate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdate/default.nix b/pkgs/development/python-modules/hdate/default.nix
index bab78d34c111..078bcada5de4 100644
--- a/pkgs/development/python-modules/hdate/default.nix
+++ b/pkgs/development/python-modules/hdate/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "hdate";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "py-libhdate";
     repo = "py-libhdate";
     tag = "v${version}";
-    hash = "sha256-75nccnGUA9sZbJKy+vgJhPFxCJvxBz9u9ni5Y4vNu4A=";
+    hash = "sha256-nM9LHcXuDpQ2j4ACF6W5H3iTJcKdbcY4bkbumIkKyeE=";
   };
 
   pythonRelaxDeps = [
