From: "Camilo Sampedro" <sampedro1903@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/qbittorrent-nox: add uids and gids
Date: Tue, 09 Jan 2024 00:11:20 +0000
Message-ID: <279716.patch.23fc6ca6acd5@nixpkgs.nixlore.dev>
In-Reply-To: <279716@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716/commits/23fc6ca6acd5e1f80762d04092a60f2a9ac4331a
X-GitHub-Login: camilosampedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are required for setting a gid and uid for the systemd unit
---
 nixos/modules/misc/ids.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 5af7284ac71a..6abf04ed10fa 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -356,6 +356,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      qbittorrent-nox = 327;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -666,6 +667,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      qbittorrent-nox = 327;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
