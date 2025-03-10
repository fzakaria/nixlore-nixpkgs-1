From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filen-desktop: 3.0.41 -> 3.0.47
Date: Mon, 10 Mar 2025 19:30:02 +0000
Message-ID: <388793.patch.5fc72781bb80@nixpkgs.nixlore.dev>
In-Reply-To: <388793@nixpkgs.nixlore.dev>
References: <388793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388793/commits/5fc72781bb803979dade0973f61043db8d78213f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filen-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 41a4b9566cdf..48f966e3ecab 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -7,13 +7,13 @@
 }:
 let
   pname = "filen-desktop";
-  version = "3.0.41";
+  version = "3.0.47";
 
   arch = builtins.head (builtins.split "-" stdenv.hostPlatform.system);
 
   src = fetchurl {
     url = "https://github.com/FilenCloudDienste/filen-desktop/releases/download/v${version}/Filen_linux_${arch}.AppImage";
-    hash = "sha256-Nao5By8Z8lMbRcp2Mgw+xaiiFzUxCm6S3SAE5FfDZpk=";
+    hash = "sha256-keaD5PUjkoFrFTCuap4DvmYq5X3Tjnq+njtiLgAZ9W8=";
   };
 
   desktopItem = makeDesktopItem {
