From: =?utf-8?q?Johannes_M=C3=BCller?= <straightshoota@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update on 1.16.3
Date: Wed, 16 Apr 2025 21:16:31 +0000
Message-ID: <399318.patch.18fea7d6d291@nixpkgs.nixlore.dev>
In-Reply-To: <399318@nixpkgs.nixlore.dev>
References: <399318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399318/commits/18fea7d6d2910ed2e4e83653667d3c433a201fbf
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 82d39160fc1e..dcb586405faa 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -318,8 +318,8 @@ rec {
   };
 
   crystal_1_16 = generic {
-    version = "1.16.1";
-    sha256 = "sha256-kbcr1t4ZskCgDdejDNYzYB/x4HLQk4Xoun9KvIW7FKc=";
+    version = "1.16.3";
+    sha256 = "sha256-U9H1tHUMyDNicZnXzEccDki5bGXdV0B2Wu2PyCksPVI=";
     binary = binaryCrystal_1_10;
     llvmPackages = llvmPackages_18;
     doCheck = false;
