From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansiwrap: mark as broken
Date: Thu, 17 Oct 2024 01:08:39 +0000
Message-ID: <349175.patch.fbe291163918@nixpkgs.nixlore.dev>
In-Reply-To: <349175@nixpkgs.nixlore.dev>
References: <349175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349175/commits/fbe291163918fb606994e568dcf182f0d29cdbb5
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansiwrap/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansiwrap/default.nix b/pkgs/development/python-modules/ansiwrap/default.nix
index f45f8c0ccaf0..48963155d0c0 100644
--- a/pkgs/development/python-modules/ansiwrap/default.nix
+++ b/pkgs/development/python-modules/ansiwrap/default.nix
@@ -9,7 +9,6 @@
   setuptools,
   textwrap3,
 }:
-
 buildPythonPackage rec {
   pname = "ansiwrap";
   version = "0.8.4";
@@ -47,5 +46,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/jonathaneunice/ansiwrap/blob/master/CHANGES.yml";
     license = licenses.asl20;
     maintainers = [ ];
+
+    broken = true;
   };
 }
