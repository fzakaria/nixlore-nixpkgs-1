From: "500InternalError" <39024699+500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] test
Date: Mon, 01 Apr 2024 01:43:11 +0000
Message-ID: <300594.patch.fde63613a412@nixpkgs.nixlore.dev>
In-Reply-To: <300594@nixpkgs.nixlore.dev>
References: <300594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300594/commits/fde63613a412b34f13f78510c79e838cb8aaabf6
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/asusctl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
index 47da8bd63b48..61aed10c640a 100644
--- a/pkgs/applications/system/asusctl/default.nix
+++ b/pkgs/applications/system/asusctl/default.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "asusctl";
-  version = "5.0.7";
+  version = "5.0.10";
 
   src = fetchFromGitLab {
     owner = "asus-linux";
     repo = "asusctl";
     rev = version;
-    hash = "sha256-thTzNB6GmzHG0BaaacmmQogRrLK1udkTYifEivwDtjM=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
   cargoHash = "";
