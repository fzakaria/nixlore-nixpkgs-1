From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coturn: remove ralith from meta.maintainers [inactivity] [no orphans]
Date: Mon, 05 Aug 2024 03:57:55 +0000
Message-ID: <332390.patch.22c6165dafb8@nixpkgs.nixlore.dev>
In-Reply-To: <332390@nixpkgs.nixlore.dev>
References: <332390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332390/commits/22c6165dafb80b18164978c7af1c977b114bad48
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/coturn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/coturn/default.nix b/pkgs/servers/coturn/default.nix
index 189c70edc99e..8578940b660c 100644
--- a/pkgs/servers/coturn/default.nix
+++ b/pkgs/servers/coturn/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/coturn/coturn/blob/${version}/ChangeLog";
     license = with licenses; [ bsd3 ];
     platforms = platforms.all;
-    maintainers = with maintainers; [ ralith _0x4A6F ];
+    maintainers = with maintainers; [ _0x4A6F ];
     broken = stdenv.isDarwin; # 2018-10-21
   };
 }
