From: "Matheus Paschoal" <paschoal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pyfa: 2.61.0 -> 2.61.3
Date: Thu, 27 Feb 2025 04:52:24 +0000
Message-ID: <385471.patch.89f462e665d4@nixpkgs.nixlore.dev>
In-Reply-To: <385471@nixpkgs.nixlore.dev>
References: <385471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385471/commits/89f462e665d4de870b847511467b77d31e2ac10f
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86f46d7cb21c95eb9e43b441612212b244b9eb81)
(cherry picked from commit 242faa0c79bfca5b057e4cbc5a8db746d693ea07)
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
