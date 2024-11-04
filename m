From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vector: format with nixfmt-rfc-style
Date: Mon, 04 Nov 2024 20:02:36 +0000
Message-ID: <353701.patch.476d7434dea6@nixpkgs.nixlore.dev>
In-Reply-To: <353701@nixpkgs.nixlore.dev>
References: <353701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353701/commits/476d7434dea6ed1404b425cfdc5034916894f010
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index 8ba2543ac1bd..cdb6f42db918 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -52,13 +52,14 @@ rustPlatform.buildRustPackage {
     };
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    perl
-    git
-    rustPlatform.bindgenHook
-  ]
+  nativeBuildInputs =
+    [
+      pkg-config
+      cmake
+      perl
+      git
+      rustPlatform.bindgenHook
+    ]
     # Provides the mig command used by the build scripts
     ++ lib.optional stdenv.hostPlatform.isDarwin darwin.bootstrap_cmds;
   buildInputs =
