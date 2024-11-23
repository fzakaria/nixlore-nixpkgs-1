From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] signal-desktop: remove unused `callPackage`
Date: Sat, 23 Nov 2024 20:20:18 +0000
Message-ID: <358561.patch.11fad619065c@nixpkgs.nixlore.dev>
In-Reply-To: <358561@nixpkgs.nixlore.dev>
References: <358561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358561/commits/11fad619065c209e118f8e79d3ee31302452cc93
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48f14f0562147ecb9973d3900e4333bd4d16904d)
---
 pkgs/by-name/si/signal-desktop/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/si/signal-desktop/generic.nix b/pkgs/by-name/si/signal-desktop/generic.nix
index 37d1f6f5a2df..28e210a7969b 100644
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
