From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] briar-desktop: add ngi team
Date: Sat, 05 Jul 2025 13:17:01 +0000
Message-ID: <422707.patch.4da2c5e9f3ac@nixpkgs.nixlore.dev>
In-Reply-To: <422707@nixpkgs.nixlore.dev>
References: <422707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422707/commits/4da2c5e9f3ac7c3ba50f21976d5e8cab4572f864
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/briar-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
index bfbfa88c48b0..ce0f1791f339 100644
--- a/pkgs/by-name/br/briar-desktop/package.nix
+++ b/pkgs/by-name/br/briar-desktop/package.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
       onny
       supinie
     ];
+    teams = with lib.teams; [ ngi ];
     platforms = [ "x86_64-linux" ];
   };
 }
