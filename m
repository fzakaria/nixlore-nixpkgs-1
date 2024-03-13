From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] yuzu, citra: add myself as maintainer for the interim
Date: Wed, 13 Mar 2024 11:22:40 +0000
Message-ID: <295587.patch.ec735173163f@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587/commits/ec735173163fa52ebdffcef6da9b9a4b32a1834a
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/citra/generic.nix | 1 +
 pkgs/applications/emulators/yuzu/mainline.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
index d247a181e07c..01b3b90ddf00 100644
--- a/pkgs/applications/emulators/citra/generic.nix
+++ b/pkgs/applications/emulators/citra/generic.nix
@@ -143,6 +143,7 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       abbradar
       ashley
+      atemu # Maintains citra until a new fork is established
       ivar
     ];
   };
diff --git a/pkgs/applications/emulators/yuzu/mainline.nix b/pkgs/applications/emulators/yuzu/mainline.nix
index 97780a66c909..fc4ba53d55d2 100644
--- a/pkgs/applications/emulators/yuzu/mainline.nix
+++ b/pkgs/applications/emulators/yuzu/mainline.nix
@@ -213,6 +213,7 @@ stdenv.mkDerivation(finalAttrs: {
     ];
     maintainers = with maintainers; [
       ashley
+      atemu # Maintains yuzu until a new fork is established
       ivar
       joshuafern
       sbruder
