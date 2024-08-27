From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/eris-server: update comment
Date: Tue, 27 Aug 2024 05:01:24 +0000
Message-ID: <337633.patch.b291f190896d@nixpkgs.nixlore.dev>
In-Reply-To: <337633@nixpkgs.nixlore.dev>
References: <337633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337633/commits/b291f190896d5dadb5747eb6ffcc81521b3d186a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5b732e9bf207a4812e354e3401acb48b696c911)
---
 nixos/modules/services/network-filesystems/eris-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/eris-server.nix b/nixos/modules/services/network-filesystems/eris-server.nix
index 104676a52c61..7ad190c62f0a 100644
--- a/nixos/modules/services/network-filesystems/eris-server.nix
+++ b/nixos/modules/services/network-filesystems/eris-server.nix
@@ -53,7 +53,7 @@ in {
         Add "get" and "put" as query elements to enable those operations.
       '';
       example = [
-        "bolt+file:///srv/eris.bolt?get&put"
+        "badger+file:///var/db/eris.badger?get&put"
         "coap+tcp://eris.example.com:5683?get"
       ];
     };
