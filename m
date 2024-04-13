From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird: add herbetom as maintainer
Date: Sat, 13 Apr 2024 18:56:18 +0000
Message-ID: <303881.patch.40fd9a46e02e@nixpkgs.nixlore.dev>
In-Reply-To: <303881@nixpkgs.nixlore.dev>
References: <303881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303881/commits/40fd9a46e02ea46d3d0a537143ba940c08a4d13a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84f74ee14b7370234d58e99d7fcc37156b5bcc1c)
---
 pkgs/servers/bird/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/bird/default.nix b/pkgs/servers/bird/default.nix
index 6d731e5fbff0..cb4ff67b49fc 100644
--- a/pkgs/servers/bird/default.nix
+++ b/pkgs/servers/bird/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     description = "BIRD Internet Routing Daemon";
     homepage = "http://bird.network.cz";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ herbetom ];
     platforms = platforms.linux;
   };
 }
