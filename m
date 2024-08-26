From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/eris-server: update comment
Date: Mon, 26 Aug 2024 06:50:00 +0000
Message-ID: <337408.patch.e12ab9845792@nixpkgs.nixlore.dev>
In-Reply-To: <337408@nixpkgs.nixlore.dev>
References: <337408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337408/commits/e12ab9845792a764c87eebea4dc2a3676df8c934
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
