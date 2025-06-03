From: "DreamingCodes" <me@dreaming.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] add expo-orbit mantainer
Date: Tue, 03 Jun 2025 17:10:25 +0000
Message-ID: <413657.patch.81ddb75e9fa2@nixpkgs.nixlore.dev>
In-Reply-To: <413657@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657/commits/81ddb75e9fa21442c4b84f0784269e89e8a089c9
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expo-orbit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
index 6fc8e50258c5..1e7668af6b77 100644
--- a/pkgs/by-name/ex/expo-orbit/package.nix
+++ b/pkgs/by-name/ex/expo-orbit/package.nix
@@ -19,7 +19,7 @@
   autoPatchelfHook,
   systemd,
   makeWrapper,
-  versionCheckHook,
+  maintainers,
 }: let
   deps = [
     alsa-lib
@@ -110,6 +110,6 @@ in
       sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
       license = lib.licenses.mit;
       platforms = ["x86_64-linux"];
-      maintainers = [];
+      maintainers = with maintainers; [dreamingcodes];
     };
   }
