From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] cmph: add missing `meta.mainProgram`
Date: Mon, 31 Mar 2025 16:37:18 +0000
Message-ID: <394954.patch.5df5826b5c05@nixpkgs.nixlore.dev>
In-Reply-To: <394954@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954/commits/5df5826b5c05506df08f1780793017e9b4c708a2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmph/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cm/cmph/package.nix b/pkgs/by-name/cm/cmph/package.nix
index 6780c294ecc5..9b4b5ef8c0bc 100644
--- a/pkgs/by-name/cm/cmph/package.nix
+++ b/pkgs/by-name/cm/cmph/package.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2
       mpl11
     ];
+    mainProgram = "cmph";
     maintainers = with lib.maintainers; [ drupol ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
