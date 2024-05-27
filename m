From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sing-box: follow upstream build tags
Date: Mon, 27 May 2024 03:00:11 +0000
Message-ID: <314986.patch.3a4bcac84e24@nixpkgs.nixlore.dev>
In-Reply-To: <314986@nixpkgs.nixlore.dev>
References: <314986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314986/commits/3a4bcac84e24845baf1fb8780f962eb30281f515
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://sing-box.sagernet.org/installation/build-from-source/#build-tags
---
 pkgs/tools/networking/sing-box/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/sing-box/default.nix b/pkgs/tools/networking/sing-box/default.nix
index 6a6867c46495..deb294aad5f7 100644
--- a/pkgs/tools/networking/sing-box/default.nix
+++ b/pkgs/tools/networking/sing-box/default.nix
@@ -24,7 +24,6 @@ buildGoModule rec {
 
   tags = [
     "with_quic"
-    "with_grpc"
     "with_dhcp"
     "with_wireguard"
     "with_ech"
@@ -32,7 +31,6 @@ buildGoModule rec {
     "with_reality_server"
     "with_acme"
     "with_clash_api"
-    "with_v2ray_api"
     "with_gvisor"
   ];
 
