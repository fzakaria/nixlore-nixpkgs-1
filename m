From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toolong: 1.4.0 -> 1.5.0
Date: Fri, 07 Mar 2025 20:07:15 +0000
Message-ID: <388011.patch.6163fc978b12@nixpkgs.nixlore.dev>
In-Reply-To: <388011@nixpkgs.nixlore.dev>
References: <388011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388011/commits/6163fc978b120c793b7046449d6a033b864247b9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolong/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toolong/package.nix b/pkgs/by-name/to/toolong/package.nix
index fe120fbead87..1acc17aef255 100644
--- a/pkgs/by-name/to/toolong/package.nix
+++ b/pkgs/by-name/to/toolong/package.nix
@@ -6,7 +6,7 @@
   toolong,
 }:
 
-python311Packages.buildPythonApplication rec {
+python311Packages.buildPythonApplication {
   pname = "toolong";
   version = "1.4.0";
   pyproject = true;
@@ -14,8 +14,8 @@ python311Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "Textualize";
     repo = "toolong";
-    tag = "v${version}";
-    hash = "sha256-Zd6j1BIrsLJqptg7BXb67qY3DaeHRHieWJoYYCDHaoc=";
+    rev = "5aa22ee878026f46d4d265905c4e1df4d37842ae"; # no tag
+    hash = "sha256-HrmU7HxWKYrbV25Y5CHLw7/7tX8Y5mTsTL1aXGGTSIo=";
   };
 
   build-system = [ python311Packages.poetry-core ];
