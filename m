From: "Louis Bailleau" <louis13.bailleau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] microsoft-edge: add maintainer bricklou
Date: Wed, 11 Jun 2025 18:55:06 +0000
Message-ID: <415918.patch.e8d985c303ca@nixpkgs.nixlore.dev>
In-Reply-To: <415918@nixpkgs.nixlore.dev>
References: <415918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415918/commits/e8d985c303ca32affd97905a4f7c4abef2b76b07
X-GitHub-Login: Bricklou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-edge/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 22790e4ebd1c..47d55aa2a4b5 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -292,6 +292,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ulrikstrid
       maeve-oake
       leleuvilela
+      bricklou
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
