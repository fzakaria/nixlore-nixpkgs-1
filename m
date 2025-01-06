From: "Yasin Uslu" <nepjua@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use 1.3.6 hash
Date: Mon, 06 Jan 2025 11:56:00 +0000
Message-ID: <371408.patch.c2c95e8e7066@nixpkgs.nixlore.dev>
In-Reply-To: <371408@nixpkgs.nixlore.dev>
References: <371408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371408/commits/c2c95e8e706691473e8030af479bea9b67c4d761
X-GitHub-Login: yasinuslu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index a8b0827db0b9..bfd07bc88bd5 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
     owner = "rustdesk";
     repo = "rustdesk";
     rev = version;
-    hash = "sha256-Ia/Wy5DJAPijotfJrPfrG/hMN3rgrX9FDqkfvljiGcU=";
+    hash = "sha256-RTJ2RYYAg8Cytv417MiG5VfCKpe7YS87LkqkSWYdMKQ=";
   };
 
   cargoLock = {
