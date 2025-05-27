From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ncdu: add defelo as maintainer
Date: Tue, 27 May 2025 12:20:35 +0000
Message-ID: <411372.patch.5436ceef5397@nixpkgs.nixlore.dev>
In-Reply-To: <411372@nixpkgs.nixlore.dev>
References: <411372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411372/commits/5436ceef5397d9c7600953c442a84bf0db57bce0
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncdu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
index cce5d30e5cc1..1db1c17fb6b2 100644
--- a/pkgs/by-name/nc/ncdu/package.nix
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       pSub
       rodrgz
+      defelo
     ];
     inherit (zig_0_14.meta) platforms;
     mainProgram = "ncdu";
