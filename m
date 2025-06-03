From: "DreamingCodes" <me@dreaming.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix maintainers import
Date: Tue, 03 Jun 2025 17:10:26 +0000
Message-ID: <413657.patch.cc184671c503@nixpkgs.nixlore.dev>
In-Reply-To: <413657@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657/commits/cc184671c5035244401a9f526ca88b9bb3f9fb23
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expo-orbit/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
index 1e7668af6b77..477a25951840 100644
--- a/pkgs/by-name/ex/expo-orbit/package.nix
+++ b/pkgs/by-name/ex/expo-orbit/package.nix
@@ -19,7 +19,6 @@
   autoPatchelfHook,
   systemd,
   makeWrapper,
-  maintainers,
 }: let
   deps = [
     alsa-lib
@@ -110,6 +109,6 @@ in
       sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
       license = lib.licenses.mit;
       platforms = ["x86_64-linux"];
-      maintainers = with maintainers; [dreamingcodes];
+      maintainers = with lib.maintainers; [dreamingcodes];
     };
   }
