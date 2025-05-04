From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tg-archive: 1.2.2 -> 1.3.0
Date: Sun, 04 May 2025 07:27:09 +0000
Message-ID: <404062.patch.f38132bea94f@nixpkgs.nixlore.dev>
In-Reply-To: <404062@nixpkgs.nixlore.dev>
References: <404062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404062/commits/f38132bea94fba7f5e0f919821d81f3b33c2ba0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tg-archive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tg/tg-archive/package.nix b/pkgs/by-name/tg/tg-archive/package.nix
index 2cde3f0a85bd..dfe236ce2ce2 100644
--- a/pkgs/by-name/tg/tg-archive/package.nix
+++ b/pkgs/by-name/tg/tg-archive/package.nix
@@ -6,7 +6,7 @@
 
 let
   pname = "tg-archive";
-  version = "1.2.2";
+  version = "1.3.0";
 
 in
 python3.pkgs.buildPythonApplication {
@@ -16,7 +16,7 @@ python3.pkgs.buildPythonApplication {
     owner = "knadh";
     repo = "tg-archive";
     tag = "v${version}";
-    hash = "sha256-baosQnA67+v0XxGrXEYjGGsKCBj1uRcYgfKkqO2GST4=";
+    hash = "sha256-/b9LmHOyFqaKiQ5FHemLmg6DZU+3zzh1jLBEI7RTu4Q=";
   };
 
   pyproject = true;
