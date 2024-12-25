From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] Update package.nix
Date: Wed, 25 Dec 2024 17:02:47 +0000
Message-ID: <368162.patch.8393b4634101@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/8393b4634101d1f8c29793cfc632392966ff0609
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manager-io/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
index 7680252d3f1e..00c198d4a75c 100644
--- a/pkgs/by-name/ma/manager-io/package.nix
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -78,7 +78,7 @@ appimageTools.wrapType2 {
     description = "Free Accounting software for Windows, Mac and Linux";
     homepage = "https://www.manager.io";
     license = with lib.licenses; [ unfree ];
-    maintainers = with lib.maintainers; [ darwincereska ]
+    maintainers = with lib.maintainers; [ darwincereska ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "x86_64-linux"
