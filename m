From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] digikam: drop libqtav dependency
Date: Tue, 23 Jul 2024 18:37:00 +0000
Message-ID: <329470.patch.282f3440bb89@nixpkgs.nixlore.dev>
In-Reply-To: <329470@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470/commits/282f3440bb8965669df136c05291fcf90b7915c2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn’t being used any more; on Qt 5 they use QtAVPlayer and on
Qt 6 they use the Qt Multimedia module.
---
 pkgs/by-name/di/digikam/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 7d75b3c6388f..297fc12f7d4b 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ (with libsForQt5; [
       libkipi
       libksane
-      libqtav
 
       qtbase
       qtxmlpatterns
