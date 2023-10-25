From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osmo-bts: remove unused let .. in
Date: Wed, 25 Oct 2023 21:54:51 +0000
Message-ID: <263443.patch.ee4dc2500309@nixpkgs.nixlore.dev>
In-Reply-To: <263443@nixpkgs.nixlore.dev>
References: <263443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263443/commits/ee4dc25003091f5106c3d93a883b8923bed9b097
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/osmocom/osmo-bts/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/servers/osmocom/osmo-bts/default.nix b/pkgs/servers/osmocom/osmo-bts/default.nix
index 6341a3b2d8b1..6ba3e2f8f0ca 100644
--- a/pkgs/servers/osmocom/osmo-bts/default.nix
+++ b/pkgs/servers/osmocom/osmo-bts/default.nix
@@ -8,10 +8,6 @@
 , libosmo-netif
 }:
 
-let
-  inherit (stdenv) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-bts";
   version = "1.7.1";
