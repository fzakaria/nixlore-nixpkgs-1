From: "Darwin" <accfordarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] formatted
Date: Wed, 25 Dec 2024 14:49:56 +0000
Message-ID: <368136.patch.ba0963653aa6@nixpkgs.nixlore.dev>
In-Reply-To: <368136@nixpkgs.nixlore.dev>
References: <368136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368136/commits/ba0963653aa6dce279ba0faf5208cdf1436675c9
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/managerio/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
index 0fabaa3c5542..07fe16ce3591 100644
--- a/pkgs/by-name/ma/managerio/package.nix
+++ b/pkgs/by-name/ma/managerio/package.nix
@@ -11,8 +11,17 @@ appimageTools.wrapType2 rec {
     hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
   };
   meta = {
-    description = "Accounting software. Available for Windows, Mac and Linux.";
-    homepage = "https://github.com/Manager-io/Manager";
+    description = "Free accounting software for Windows, Mac and Linux";
+    homepage = "https://www.manager.io/";
     maintainers = with lib.maintainers; [ darwincereska ];
+   license = with lib.licenses; [ free ]; # Unspecified freeware
+   sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+      # "x86_64-windows" # Windows ones are optional, really, feel free to exclude them
+      # "i686-windows"
+   ];
   };
 }
