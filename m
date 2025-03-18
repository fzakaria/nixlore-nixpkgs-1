From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortls: 3.1.2 -> 3.2.2
Date: Tue, 18 Mar 2025 09:56:28 +0000
Message-ID: <390910.patch.668bcd75015f@nixpkgs.nixlore.dev>
In-Reply-To: <390910@nixpkgs.nixlore.dev>
References: <390910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390910/commits/668bcd75015fed8d6aef28adee5192f8a817041b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/fortls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/fortls/default.nix b/pkgs/development/tools/language-servers/fortls/default.nix
index 7f43ffe95f5d..e0b970181b57 100644
--- a/pkgs/development/tools/language-servers/fortls/default.nix
+++ b/pkgs/development/tools/language-servers/fortls/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonApplication rec {
   pname = "fortls";
-  version = "3.1.2";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "fortran-lang";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-mOYPtysPj+JczRPTeM1DUckAH0XC9cO1ssP8pviYa0E=";
+    hash = "sha256-cUZBr+dtTFbd68z6ts4quIPp9XYMikUBrCq+icrZ1KU=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
