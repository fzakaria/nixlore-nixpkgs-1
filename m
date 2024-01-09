From: "Camilo Sampedro" <sampedro1903@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/qbittorrent-nox: add qbittorrent-nox to modules list
Date: Tue, 09 Jan 2024 00:11:21 +0000
Message-ID: <279716.patch.0c52251dd662@nixpkgs.nixlore.dev>
In-Reply-To: <279716@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716/commits/0c52251dd662d716503492dc8ebb3f650614cda8
X-GitHub-Login: camilosampedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be able to use it
---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8fc2053590b4..03cafd7ba36e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1235,6 +1235,7 @@
   ./services/torrent/magnetico.nix
   ./services/torrent/opentracker.nix
   ./services/torrent/peerflix.nix
+  ./services/torrent/qbittorrent-nox.nix
   ./services/torrent/rtorrent.nix
   ./services/torrent/transmission.nix
   ./services/torrent/torrentstream.nix
