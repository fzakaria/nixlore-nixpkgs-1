From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickshell: add support for webp images
Date: Mon, 30 Jun 2025 11:53:58 +0000
Message-ID: <421222.patch.b195bd35775e@nixpkgs.nixlore.dev>
In-Reply-To: <421222@nixpkgs.nixlore.dev>
References: <421222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421222/commits/b195bd35775e2a6d1ce66bae3c8fc787c2a50747
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickshell/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
index d0a63207e014..43e704fe22fa 100644
--- a/pkgs/by-name/qu/quickshell/package.nix
+++ b/pkgs/by-name/qu/quickshell/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtdeclarative
     qt6.qtwayland
     qt6.qtsvg
+    qt6.qtimageformats
     cli11
     wayland
     wayland-protocols
