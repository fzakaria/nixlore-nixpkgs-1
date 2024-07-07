From: "hand7s" <117505144+s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] edited package.nix
Date: Sun, 07 Jul 2024 09:08:45 +0000
Message-ID: <325215.patch.b49d40e9bf45@nixpkgs.nixlore.dev>
In-Reply-To: <325215@nixpkgs.nixlore.dev>
References: <325215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325215/commits/b49d40e9bf4545c8e1e0bb8c705ab72c52cc5875
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pollymc-unwrapped/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
index d63dc72d06c0..8212faea0b16 100644
--- a/pkgs/by-name/po/pollymc-unwrapped/package.nix
+++ b/pkgs/by-name/po/pollymc-unwrapped/package.nix
@@ -110,7 +110,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/fn2006/PollyMC";
     changelog = "https://github.com/fn2006/PollyMC/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ fn2006 ];
+    maintainers = with lib.maintainers; [
+      fn2006
+    ];
     mainProgram = "pollymc";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
