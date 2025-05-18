From: "Filippo Biondi" <filibiondi2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Removed redundant parenthesis
Date: Sun, 18 May 2025 11:21:59 +0000
Message-ID: <408334.patch.97a7e548054f@nixpkgs.nixlore.dev>
In-Reply-To: <408334@nixpkgs.nixlore.dev>
References: <408334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408334/commits/97a7e548054f33fc7f0451d5acdf231ef85aee09
X-GitHub-Login: filippo-biondi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dts-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dt/dts-lsp/package.nix b/pkgs/by-name/dt/dts-lsp/package.nix
index fd7710dfb456..19950bc6802b 100644
--- a/pkgs/by-name/dt/dts-lsp/package.nix
+++ b/pkgs/by-name/dt/dts-lsp/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage ({
+rustPlatform.buildRustPackage {
   pname = "dts-lsp";
   version = "0.1.5-unstable-2025-03-24";
 
@@ -25,4 +25,4 @@ rustPlatform.buildRustPackage ({
     maintainers = with lib.maintainers; [ filippo-biondi ];
     platforms = with lib.platforms; darwin ++ linux;
   };
-})
+}
