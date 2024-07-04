From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] cemu: fix strict deps
Date: Thu, 04 Jul 2024 12:09:59 +0000
Message-ID: <324545.patch.0ac2c427e07e@nixpkgs.nixlore.dev>
In-Reply-To: <324545@nixpkgs.nixlore.dev>
References: <324545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324545/commits/0ac2c427e07e403c9f9467d2ca2b4471ff4c3389
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add wxGTK32 to nativeBuildInputs
---
 pkgs/by-name/ce/cemu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 259e2fe18967..6a1e0b50d893 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -73,6 +73,7 @@ in stdenv.mkDerivation (finalAttrs: {
     nasm
     ninja
     pkg-config
+    wxGTK32
   ];
 
   buildInputs = [
