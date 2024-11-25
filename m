From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenon: 0.9.1 -> 0.9.3
Date: Mon, 25 Nov 2024 13:18:42 +0000
Message-ID: <358987.patch.e17e5ac7b082@nixpkgs.nixlore.dev>
In-Reply-To: <358987@nixpkgs.nixlore.dev>
References: <358987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358987/commits/e17e5ac7b082763fdd838e3878d432c2c7022216
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xenon/package.nix b/pkgs/by-name/xe/xenon/package.nix
index f3b3f3f50320..2ecff603e714 100644
--- a/pkgs/by-name/xe/xenon/package.nix
+++ b/pkgs/by-name/xe/xenon/package.nix
@@ -5,7 +5,7 @@
 
 let
   pname = "xenon";
-  version = "0.9.1";
+  version = "0.9.3";
 in
 python3.pkgs.buildPythonApplication {
 
@@ -14,7 +14,7 @@ python3.pkgs.buildPythonApplication {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-1nRREcPiWLdJpP1CSxuJnZnqGDzqIyNl7i+I/n2AwDs=";
+    hash = "sha256-SnU42LoIql15BV+z4LI5PAvW19FqSrD83vAu8fEKQ/o=";
   };
 
   doCheck = false;
