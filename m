From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librist: remove sebtm as maintainer
Date: Tue, 03 Dec 2024 19:07:27 +0000
Message-ID: <361525.patch.99a6022ebfbd@nixpkgs.nixlore.dev>
In-Reply-To: <361525@nixpkgs.nixlore.dev>
References: <361525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361525/commits/99a6022ebfbd5ff07377a863046d6bf1f7ee07b6
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 97fbece7aa27..a98400a89d35 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     description = "Library that can be used to easily add the RIST protocol to your application";
     homepage = "https://code.videolan.org/rist/librist";
     license = with licenses; [ bsd2 mit isc ];
-    maintainers = with maintainers; [ raphaelr sebtm ];
+    maintainers = with maintainers; [ raphaelr ];
     platforms = platforms.all;
   };
 }
