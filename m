From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] Update package.nix
Date: Wed, 25 Dec 2024 15:00:14 +0000
Message-ID: <368140.patch.2a341e10df25@nixpkgs.nixlore.dev>
In-Reply-To: <368140@nixpkgs.nixlore.dev>
References: <368140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368140/commits/2a341e10df25a5aecbfbbe7e5a46e2bd3152967d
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
