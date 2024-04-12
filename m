From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] synology-drive-client: add aarch64-darwin support
Date: Fri, 12 Apr 2024 02:08:08 +0000
Message-ID: <303511.patch.d2bc1006a686@nixpkgs.nixlore.dev>
In-Reply-To: <303511@nixpkgs.nixlore.dev>
References: <303511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303511/commits/d2bc1006a686e51c3fcb9ecb65acaa5da80a5f83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/synology-drive-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
index f29d06af5985..172e5bfb669a 100644
--- a/pkgs/applications/networking/synology-drive-client/default.nix
+++ b/pkgs/applications/networking/synology-drive-client/default.nix
@@ -10,7 +10,7 @@ let
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     maintainers = with maintainers; [ jcouyang MoritzBoehme ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
     mainProgram = "synology-drive";
   };
   passthru.updateScript = writeScript "update-synology-drive-client" ''
