From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] snakemake: format
Date: Mon, 14 Oct 2024 20:24:33 +0000
Message-ID: <348616.patch.49a382308c4d@nixpkgs.nixlore.dev>
In-Reply-To: <348616@nixpkgs.nixlore.dev>
References: <348616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348616/commits/49a382308c4d68bb6094639403dbc8b4570dac94
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snakemake/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
index 07cc2ceaedcc..4e11f5f520af 100644
--- a/pkgs/by-name/sn/snakemake/package.nix
+++ b/pkgs/by-name/sn/snakemake/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, fetchPypi
-, python3
-, stress
+{
+  lib,
+  fetchPypi,
+  python3,
+  stress,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -133,6 +134,10 @@ python3.pkgs.buildPythonApplication rec {
       workflows are essentially Python scripts extended by declarative code to define
       rules. Rules describe how to create output files from input files.
     '';
-    maintainers = with maintainers; [ helkafen renatoGarcia veprbl ];
+    maintainers = with maintainers; [
+      helkafen
+      renatoGarcia
+      veprbl
+    ];
   };
 }
