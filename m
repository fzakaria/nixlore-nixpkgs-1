From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] microsoft-edge: remove emaryn from maintainers
Date: Wed, 11 Jun 2025 18:58:00 +0000
Message-ID: <415919.patch.aa59877f9b99@nixpkgs.nixlore.dev>
In-Reply-To: <415919@nixpkgs.nixlore.dev>
References: <415919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415919/commits/aa59877f9b993c064dd2c09517cad7a79717f76e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e85e8cc51cf77013aed2924ccc78823e37b83f5d)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 1421db780582..22790e4ebd1c 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -290,7 +290,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       cholli
       ulrikstrid
-      emaryn
       maeve-oake
       leleuvilela
     ];
