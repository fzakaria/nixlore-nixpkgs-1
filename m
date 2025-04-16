From: =?utf-8?q?Johannes_M=C3=BCller?= <straightshoota@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crystal: 1.16.1
Date: Wed, 16 Apr 2025 21:16:30 +0000
Message-ID: <399318.patch.8ae8bcd7f820@nixpkgs.nixlore.dev>
In-Reply-To: <399318@nixpkgs.nixlore.dev>
References: <399318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399318/commits/8ae8bcd7f8201b278a3c9ef2a79eb1ac9426a95a
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index f87a4a0ab37d..82d39160fc1e 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -317,5 +317,13 @@ rec {
     doCheck = false;
   };
 
-  crystal = crystal_1_15;
+  crystal_1_16 = generic {
+    version = "1.16.1";
+    sha256 = "sha256-kbcr1t4ZskCgDdejDNYzYB/x4HLQk4Xoun9KvIW7FKc=";
+    binary = binaryCrystal_1_10;
+    llvmPackages = llvmPackages_18;
+    doCheck = false;
+  };
+
+  crystal = crystal_1_16;
 }
