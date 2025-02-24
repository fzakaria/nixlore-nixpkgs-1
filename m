From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] electron_28-bin: drop
Date: Mon, 24 Feb 2025 16:44:44 +0000
Message-ID: <384809.patch.9fd203c1f153@nixpkgs.nixlore.dev>
In-Reply-To: <384809@nixpkgs.nixlore.dev>
References: <384809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384809/commits/9fd203c1f153e9d8090292071f0f3d9ccd9a5a63
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL in 2024-06.
---
 pkgs/development/tools/electron/binary/info.json | 11 -----------
 pkgs/top-level/all-packages.nix                  |  2 --
 2 files changed, 13 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 4ab77e6eddaa..35cc2b84addb 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -1,15 +1,4 @@
 {
-    "28": {
-        "hashes": {
-            "aarch64-darwin": "c310ab098d8849c4aa05f05b1c8521031241a046e023a911f964fd1db31c64c9",
-            "aarch64-linux": "f77107266581a6b9880757876518df1c4bf6eeff5c193bb5de0a8f6c9902bd1f",
-            "armv7l-linux": "384d8b43f52b5350a438031ad12980418fc244b4b0aecfa5f7dcc3d6f103ebed",
-            "headers": "1d407g6yb81l9p0pbsidrsmnzkrwb4f2qb221kc9k2r7qdpf64px",
-            "x86_64-darwin": "6bc63916b7fe52de7559e7631fef5c93315a18ee90a0d3d08168c91414b09ecf",
-            "x86_64-linux": "20f6be493cbd6c9924206e744b1c490af1f97f4735451b9dc19f0d305366d546"
-        },
-        "version": "28.3.3"
-    },
     "29": {
         "hashes": {
             "aarch64-darwin": "077c7abc2c8f1117863141fb5662684fc1320823e0e0aab6c42ad97bcfcceace",
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba5c91a1ea2e..944b70f54305 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7476,7 +7476,6 @@ with pkgs;
   electron-source = callPackage ../development/tools/electron { };
 
   inherit (callPackages ../development/tools/electron/binary { })
-    electron_28-bin
     electron_29-bin
     electron_30-bin
     electron_31-bin
@@ -7494,7 +7493,6 @@ with pkgs;
     electron-chromedriver_34
     ;
 
-  electron_28 = electron_28-bin;
   electron_29 = electron_29-bin;
   electron_30 = electron_30-bin;
   electron_31 = electron_31-bin;
