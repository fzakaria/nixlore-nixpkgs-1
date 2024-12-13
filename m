From: "Matheus Paschoal" <paschoal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.61.0 -> 2.61.3
Date: Fri, 13 Dec 2024 18:26:56 +0000
Message-ID: <364987.patch.86f46d7cb21c@nixpkgs.nixlore.dev>
In-Reply-To: <364987@nixpkgs.nixlore.dev>
References: <364987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364987/commits/86f46d7cb21c95eb9e43b441612212b244b9eb81
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index 949f99618882..f91b7acfe0b7 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -8,7 +8,7 @@
   gdk-pixbuf,
 }:
 let
-  version = "2.61.0";
+  version = "2.61.3";
 in
 python3Packages.buildPythonApplication rec {
   inherit version;
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     owner = "pyfa-org";
     repo = "Pyfa";
     rev = "refs/tags/v${version}";
-    hash = "sha256-VSuRQugUODc+LbhKbzsA09pnqPEIAt0pQS2An/p7r9A=";
+    hash = "sha256-i8NcRTn817gqwQP6j0RPUJkq09eTI4nfe3EVqYnWRpo=";
   };
 
   build-system = [ python3Packages.setuptools ];
