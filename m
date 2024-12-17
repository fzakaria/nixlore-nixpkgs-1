From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcomet: 2.11.0 -> 2.12.0
Date: Tue, 17 Dec 2024 01:00:27 +0000
Message-ID: <365744.patch.fc7be6746c2f@nixpkgs.nixlore.dev>
In-Reply-To: <365744@nixpkgs.nixlore.dev>
References: <365744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365744/commits/fc7be6746c2f660cead91c9d6a55eeb0122fa3b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcomet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
index e41f55c7d49a..6b09f16ba3b4 100644
--- a/pkgs/by-name/bi/bitcomet/package.nix
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "bitcomet";
-  version = "2.11.0";
+  version = "2.12.0";
   src = fetchurl {
     url = "https://download.bitcomet.com/linux/x86_64/BitComet-${version}-x86_64.AppImage";
-    hash = "sha256-YBM4xeeqvzvGoGHqOPForqDYt9U9ooG31jG2ickeq4o=";
+    hash = "sha256-TbEdormqEZJymOQF8ftpZ6JBU1AeCdkQ/FAzRYrgaJ4=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
