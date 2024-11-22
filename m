From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] signal-desktop: remove unused `callPackage`
Date: Fri, 22 Nov 2024 16:39:50 +0000
Message-ID: <358187.patch.48f14f056214@nixpkgs.nixlore.dev>
In-Reply-To: <358187@nixpkgs.nixlore.dev>
References: <358187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358187/commits/48f14f0562147ecb9973d3900e4333bd4d16904d
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/si/signal-desktop/generic.nix b/pkgs/by-name/si/signal-desktop/generic.nix
index 9eb276abb9ce..27e871aeb548 100644
--- a/pkgs/by-name/si/signal-desktop/generic.nix
+++ b/pkgs/by-name/si/signal-desktop/generic.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  callPackage,
   fetchurl,
   autoPatchelfHook,
   noto-fonts-color-emoji,
