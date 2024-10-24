From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] yazi-unwrapped: add khaneliman maintainer
Date: Thu, 24 Oct 2024 04:46:07 +0000
Message-ID: <350847.patch.21b6195bf9b8@nixpkgs.nixlore.dev>
In-Reply-To: <350847@nixpkgs.nixlore.dev>
References: <350847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350847/commits/21b6195bf9b8b9a9fa5d092be366ec5fb0130db1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi-unwrapped/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
index 561eea7fdb0d..8c260b3dd7b2 100644
--- a/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ b/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -46,11 +46,12 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/sxyazi/yazi";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      xyenon
-      matthiasbeyer
-      linsui
       eljamm
+      khaneliman
+      linsui
+      matthiasbeyer
       uncenter
+      xyenon
     ];
     mainProgram = "yazi";
   };
