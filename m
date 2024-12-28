From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy,xcaddy: remove emilylange from maintainers
Date: Sat, 28 Dec 2024 20:40:25 +0000
Message-ID: <368919.patch.6d219dc62b32@nixpkgs.nixlore.dev>
In-Reply-To: <368919@nixpkgs.nixlore.dev>
References: <368919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368919/commits/6d219dc62b32a62cde7332253b51bfb6c887ab2e
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix  | 2 +-
 pkgs/by-name/xc/xcaddy/package.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 5a07a76181cf..f8ec6cd070dd 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -83,6 +83,6 @@ buildGoModule {
     description = "Fast and extensible multi-platform HTTP/1-2-3 web server with automatic HTTPS";
     license = licenses.asl20;
     mainProgram = "caddy";
-    maintainers = with maintainers; [ Br1ght0ne emilylange techknowlogick ];
+    maintainers = with maintainers; [ Br1ght0ne techknowlogick ];
   };
 }
diff --git a/pkgs/by-name/xc/xcaddy/package.nix b/pkgs/by-name/xc/xcaddy/package.nix
index 907ac80b0d0e..fc21390fcd48 100644
--- a/pkgs/by-name/xc/xcaddy/package.nix
+++ b/pkgs/by-name/xc/xcaddy/package.nix
@@ -37,7 +37,6 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       tjni
-      emilylange
     ];
   };
 }
