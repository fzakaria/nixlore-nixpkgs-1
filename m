From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.arcam-fmj: 3.1.2 -> 3.2.0
Date: Sat, 12 Dec 2026 18:29:09 +0000
Message-ID: <601455.patch.e4fb992f8730@nixpkgs.nixlore.dev>
In-Reply-To: <601455@nixpkgs.nixlore.dev>
References: <601455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601455/commits/e4fb992f8730c2a958221fb597257f7370e5abf0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elupus/arcam_fmj/compare/3.1.2...3.2.0

Changelog: https://github.com/elupus/arcam_fmj/releases/tag/3.2.0
---
 pkgs/development/python-modules/arcam-fmj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
index 3c1024db52bc..70853e8c3061 100644
--- a/pkgs/development/python-modules/arcam-fmj/default.nix
+++ b/pkgs/development/python-modules/arcam-fmj/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "arcam-fmj";
-  version = "3.1.2";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "arcam_fmj";
     tag = version;
-    hash = "sha256-W03wTlUa/lf825nbrZjz9ykFWkAxhcW6RI/a/QOkNcw=";
+    hash = "sha256-joEgIGIT9IFbSJCLyJkdS3tMrxETvQDie3/w0ILZdAA=";
   };
 
   build-system = [
