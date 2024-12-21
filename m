From: "Dominic" <email@dwrege.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librewolf-bin: add dwrege as maintainer
Date: Sat, 21 Dec 2024 15:35:16 +0000
Message-ID: <367133.patch.3e53960c839b@nixpkgs.nixlore.dev>
In-Reply-To: <367133@nixpkgs.nixlore.dev>
References: <367133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367133/commits/3e53960c839b89cb7758ee3466209adbe0f9136c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 120d181dbe1cddcb27332a65fa57cf51c35a4a24)
---
 pkgs/by-name/li/librewolf-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
index d6b0960df7c6..ef7e888bbf7d 100644
--- a/pkgs/by-name/li/librewolf-bin/package.nix
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -27,7 +27,7 @@ appimageTools.wrapType2 {
     description = "Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
     homepage = "https://librewolf.net";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ dwrege ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "librewolf";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
