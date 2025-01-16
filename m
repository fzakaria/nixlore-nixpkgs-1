From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcomet: 2.12.0 -> 2.12.1
Date: Thu, 16 Jan 2025 03:58:38 +0000
Message-ID: <374216.patch.79371f35ee1a@nixpkgs.nixlore.dev>
In-Reply-To: <374216@nixpkgs.nixlore.dev>
References: <374216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374216/commits/79371f35ee1a29643d924ded6eeb33dfee025ec1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcomet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
index 6b09f16ba3b4..b7f0ebdc64d6 100644
--- a/pkgs/by-name/bi/bitcomet/package.nix
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "bitcomet";
-  version = "2.12.0";
+  version = "2.12.1";
   src = fetchurl {
     url = "https://download.bitcomet.com/linux/x86_64/BitComet-${version}-x86_64.AppImage";
-    hash = "sha256-TbEdormqEZJymOQF8ftpZ6JBU1AeCdkQ/FAzRYrgaJ4=";
+    hash = "sha256-iaUPf9gSTd2m641Ja9/5v4wkO3H4+R08YXohLCeFuTQ=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
