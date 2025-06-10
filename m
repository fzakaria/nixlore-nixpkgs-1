From: "vinicius" <viniciusvilela19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] microsoft-edge: add maintainer leleuvilela
Date: Tue, 10 Jun 2025 08:36:53 +0000
Message-ID: <415525.patch.6c3eedca6109@nixpkgs.nixlore.dev>
In-Reply-To: <415525@nixpkgs.nixlore.dev>
References: <415525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415525/commits/6c3eedca6109321263e7f5e6d8b308790554a12e
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c02eb62cbf0778db8ab7901cd21f4e8cdafd2f0d)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index dee3e49cbce9..0a60180a2163 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -287,6 +287,7 @@ stdenv.mkDerivation (finalAttrs: {
       cholli
       ulrikstrid
       maeve-oake
+      leleuvilela
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
