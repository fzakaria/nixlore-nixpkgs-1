From: "Camilo Sampedro" <sampedro1903@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/qbittorrent-nox: cleanup unused variables
Date: Tue, 09 Jan 2024 00:11:23 +0000
Message-ID: <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
In-Reply-To: <279716@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716/commits/793e45463a624a0319a080ab0c59f2a68364a5a5
X-GitHub-Login: camilosampedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/qbittorrent-nox.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
index 235905223a00..6d9ed8b50c4b 100644
--- a/nixos/modules/services/torrent/qbittorrent-nox.nix
+++ b/nixos/modules/services/torrent/qbittorrent-nox.nix
@@ -4,9 +4,6 @@ with lib;
 
 let
   cfg = config.services.qbittorrent-nox;
-  cfg_web = config.services.qbittorrent-nox.web;
-
-  listToRange = x: { from = elemAt x 0; to = elemAt x 1; };
 in {
   options = {
     services = {
