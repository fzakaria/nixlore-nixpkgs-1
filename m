From: "Guillaume Matheron" <guillaume@hellowatt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jailer: 16.1.4 -> 16.2
Date: Mon, 27 May 2024 13:32:57 +0000
Message-ID: <315090.patch.a79aadfa640c@nixpkgs.nixlore.dev>
In-Reply-To: <315090@nixpkgs.nixlore.dev>
References: <315090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315090/commits/a79aadfa640cc5cbfe467ea81548d5e167ab46cd
X-GitHub-Login: guillaumematheron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Wisser/Jailer/releases/tag/v16.2
---
 pkgs/by-name/ja/jailer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jailer/package.nix b/pkgs/by-name/ja/jailer/package.nix
index 867d813b1f41..b47c51a78d17 100644
--- a/pkgs/by-name/ja/jailer/package.nix
+++ b/pkgs/by-name/ja/jailer/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   name = "jailer";
-  version = "16.1.4";
+  version = "16.2";
 
   src = fetchFromGitHub {
     owner = "Wisser";
     repo = "Jailer";
-    rev = "dcde48b2e0c7b68cc1b6f73c80fde06fdf31fdc6";
-    sha256 = "sha256-cPOWW2z44vCc/Fw1zYZUsYafgKr82e0g+K0Db5A9F5M=";
+    rev = "bc00c6883bac0d09b549e35a10e202da477e4cb1";
+    sha256 = "sha256-nXxTKbhvrBlorNqiF3wZDEgf1VrBamWw8ZSQSUqpGT8=";
   };
 
 
