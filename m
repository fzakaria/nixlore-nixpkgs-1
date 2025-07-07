From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] librecast: add ngi team
Date: Mon, 07 Jul 2025 13:21:18 +0000
Message-ID: <423201.patch.8e27aa894075@nixpkgs.nixlore.dev>
In-Reply-To: <423201@nixpkgs.nixlore.dev>
References: <423201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423201/commits/8e27aa89407589a136c295907cdc0fd7acde93fa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aef40445c1bc9fc4a4121879f7c70ce55782eb27)
---
 pkgs/by-name/li/librecast/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librecast/package.nix b/pkgs/by-name/li/librecast/package.nix
index 1c652edb2757..09788ebe8f46 100644
--- a/pkgs/by-name/li/librecast/package.nix
+++ b/pkgs/by-name/li/librecast/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
       jasonodoom
       jleightcap
     ];
+    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.gnu;
   };
 })
