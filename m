From: "Darwin" <accfordarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] formatting
Date: Wed, 25 Dec 2024 14:49:57 +0000
Message-ID: <368136.patch.8743deacc60d@nixpkgs.nixlore.dev>
In-Reply-To: <368136@nixpkgs.nixlore.dev>
References: <368136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368136/commits/8743deacc60dc10deaea74367e7baa6a53ed6d66
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/managerio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
index 07fe16ce3591..2199b7fe61e3 100644
--- a/pkgs/by-name/ma/managerio/package.nix
+++ b/pkgs/by-name/ma/managerio/package.nix
@@ -14,14 +14,14 @@ appimageTools.wrapType2 rec {
     description = "Free accounting software for Windows, Mac and Linux";
     homepage = "https://www.manager.io/";
     maintainers = with lib.maintainers; [ darwincereska ];
-   license = with lib.licenses; [ free ]; # Unspecified freeware
-   sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = with lib.licenses; [ free ]; # Unspecified freeware
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
       "aarch64-darwin"
       # "x86_64-windows" # Windows ones are optional, really, feel free to exclude them
       # "i686-windows"
-   ];
+    ];
   };
 }
