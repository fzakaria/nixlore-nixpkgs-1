From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] u-config-unwrapped: add marcin-serwin as a maintainer
Date: Wed, 20 Nov 2024 20:12:08 +0000
Message-ID: <357648.patch.d734cff4c6d6@nixpkgs.nixlore.dev>
In-Reply-To: <357648@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648/commits/d734cff4c6d6e0129557fc9d1d86b60e8211d4bc
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config-unwrapped/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
index e4045f4bafaf..0d77732f90f9 100644
--- a/pkgs/by-name/u-/u-config-unwrapped/package.nix
+++ b/pkgs/by-name/u-/u-config-unwrapped/package.nix
@@ -70,7 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Smaller, simpler, portable pkg-config clone";
     homepage = "https://github.com/skeeto/u-config";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ sigmanificient ];
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      marcin-serwin
+    ];
     platforms = lib.platforms.all;
     mainProgram = "pkg-config";
   };
