From: "Bradley Nelson" <bradely@nel.family>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fix: meta info typo
Date: Sun, 25 Feb 2024 07:08:14 +0000
Message-ID: <291303.patch.8d284b21e638@nixpkgs.nixlore.dev>
In-Reply-To: <291303@nixpkgs.nixlore.dev>
References: <291303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291303/commits/8d284b21e6389689053ddc27fa3bc3359fa17989
X-GitHub-Login: BCNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdns-reflector/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdns-reflector/package.nix b/pkgs/by-name/md/mdns-reflector/package.nix
index b0454ac268bd..f1786015305f 100644
--- a/pkgs/by-name/md/mdns-reflector/package.nix
+++ b/pkgs/by-name/md/mdns-reflector/package.nix
@@ -18,7 +18,7 @@
     description = "A lightweight and performant multicast DNS (mDNS) reflector";
     homepage = "https://github.com/vfreex/mdns-reflector";
     license = licenses.gpl3Only;
-    meta.platforms = platforms.linux;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ bcnelson ];
     mainProgram = "mdns-reflector";
   };
