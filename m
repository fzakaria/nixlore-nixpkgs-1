From: =?utf-8?q?R=C3=A9mi_Akirazar?= <randormi@devcpu.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vintagestory: add niraethm as maintainer
Date: Mon, 20 Jan 2025 22:59:03 +0000
Message-ID: <375400.patch.70c5bc2806af@nixpkgs.nixlore.dev>
In-Reply-To: <375400@nixpkgs.nixlore.dev>
References: <375400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375400/commits/70c5bc2806afd870f90d50edc45aed3181aa6ca5
X-GitHub-Login: randormi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 361550405f88..736f5312ca16 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -100,6 +100,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       artturin
       gigglesquid
+      niraethm
     ];
   };
 }
