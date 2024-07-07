From: "hand7s" <117505144+s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] edited package.nix
Date: Sun, 07 Jul 2024 09:08:46 +0000
Message-ID: <325215.patch.8a3f99d71481@nixpkgs.nixlore.dev>
In-Reply-To: <325215@nixpkgs.nixlore.dev>
References: <325215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325215/commits/8a3f99d71481155d42375572c898ed1d9d0b390e
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no fn2006 here
---
 pkgs/by-name/po/pollymc-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
index 8212faea0b16..7a5af5bf0101 100644
--- a/pkgs/by-name/po/pollymc-unwrapped/package.nix
+++ b/pkgs/by-name/po/pollymc-unwrapped/package.nix
@@ -111,7 +111,8 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/fn2006/PollyMC/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      fn2006
+      # fn2006
+      # ^ maybe i'll be here 
     ];
     mainProgram = "pollymc";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
