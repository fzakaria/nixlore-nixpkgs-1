From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php81Extensions.xdebug: 3.3.2 -> 3.4.0alpha1
Date: Mon, 12 Aug 2024 10:17:53 +0000
Message-ID: <334100.patch.79497d41f01b@nixpkgs.nixlore.dev>
In-Reply-To: <334100@nixpkgs.nixlore.dev>
References: <334100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334100/commits/79497d41f01b924c8254a401043d4e328a0deeea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/xdebug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/xdebug/default.nix b/pkgs/development/php-packages/xdebug/default.nix
index 83e6950b0fe7..2df1eb8e0375 100644
--- a/pkgs/development/php-packages/xdebug/default.nix
+++ b/pkgs/development/php-packages/xdebug/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "3.3.2";
+  version = "3.4.0alpha1";
 in
 buildPecl {
   inherit version;
@@ -16,7 +16,7 @@ buildPecl {
     owner = "xdebug";
     repo = "xdebug";
     rev = version;
-    hash = "sha256-3Hj/6pFLwJkVfsUIkX9lP8cOa1cVjobqHZd/cnH0TaU=";
+    hash = "sha256-rV+1nwygtGFwp+OTedwTDc9JMlS4rESgMk3MLblFOZM=";
   };
 
   doCheck = true;
