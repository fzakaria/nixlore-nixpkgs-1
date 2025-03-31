From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cstruct: 6.0 -> 6.1
Date: Mon, 31 Mar 2025 22:51:17 +0000
Message-ID: <395031.patch.b0f00c031d29@nixpkgs.nixlore.dev>
In-Reply-To: <395031@nixpkgs.nixlore.dev>
References: <395031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395031/commits/b0f00c031d29c9d6d6e8e8610fc6328394b9c30c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cstruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cstruct/default.nix b/pkgs/development/python-modules/cstruct/default.nix
index 0f97c18454af..2599e7f7ad82 100644
--- a/pkgs/development/python-modules/cstruct/default.nix
+++ b/pkgs/development/python-modules/cstruct/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "cstruct";
-  version = "6.0";
+  version = "6.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "andreax79";
     repo = "python-cstruct";
     tag = "v${version}";
-    hash = "sha256-+0mov6TkvezDAlu+aFvMhk8yr694KQdVJ20ZjgoePMk=";
+    hash = "sha256-9MC6f8U++vJkglBmGMTmiamE8XqUNKTzKOz7TA148Ys=";
   };
 
   pythonImportsCheck = [ "cstruct" ];
