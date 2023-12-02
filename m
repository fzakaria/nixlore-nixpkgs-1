From: "Orel" <ryiseld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disk-inventory-x: add support for aarch64-darwin
Date: Sat, 02 Dec 2023 13:53:10 +0000
Message-ID: <271672.patch.97d6cc4d397d@nixpkgs.nixlore.dev>
In-Reply-To: <271672@nixpkgs.nixlore.dev>
References: <271672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271672/commits/97d6cc4d397d8db38407e823da7cc8444033996e
X-GitHub-Login: orellazri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/disk-inventory-x/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/disk-inventory-x/default.nix b/pkgs/tools/filesystems/disk-inventory-x/default.nix
index 008781d4cd45..6db0a4ec0eb7 100644
--- a/pkgs/tools/filesystems/disk-inventory-x/default.nix
+++ b/pkgs/tools/filesystems/disk-inventory-x/default.nix
@@ -30,6 +30,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ emilytrau Enzime ];
-    platforms = [ "x86_64-darwin" ];
+    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
   };
 })
