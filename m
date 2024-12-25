From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] Update pkgs/by-name/ma/manager-io/package.nix
Date: Wed, 25 Dec 2024 17:02:44 +0000
Message-ID: <368162.patch.a265ccc1f6fe@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/a265ccc1f6fe79a6d3f96d86423c60aea1572ea5
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/by-name/ma/manager-io/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
index 3dae9743a3ec..dbe6d1a2d7b7 100644
--- a/pkgs/by-name/ma/manager-io/package.nix
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -19,7 +19,7 @@ appimageTools.wrapType2 rec {
     description = "Accounting software for Windows, Mac and Linux";
     homepage = "https://www.manager.io";
     maintainers = with lib.maintainers; [ darwincereska ];
-    license = with lib.licenses; [ unfree ]; # Unspecified freeware
+    license = with lib.licenses; [ unfree ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "x86_64-linux"
