From: "DreamingCodes" <me@dreaming.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] enable install check
Date: Tue, 03 Jun 2025 17:10:27 +0000
Message-ID: <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
In-Reply-To: <413657@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657/commits/f85ca20785a6be31fbf0b86126e3581d601229cc
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expo-orbit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
index 477a25951840..85f99cafe20d 100644
--- a/pkgs/by-name/ex/expo-orbit/package.nix
+++ b/pkgs/by-name/ex/expo-orbit/package.nix
@@ -98,7 +98,7 @@ in
       runHook postInstall
     '';
 
-    doInstallCheck = false;
+    doInstallCheck = true;
 
     passthru.updateScript = ./update.sh;
 
