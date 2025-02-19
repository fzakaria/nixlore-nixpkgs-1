From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/50] cnspec: unpin go
Date: Wed, 19 Feb 2025 09:48:18 +0000
Message-ID: <383299.patch.47508ef0ee54@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/47508ef0ee54ac24bb54f31e456324495b1e8b42
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f66051aaeda5..ef8243b122de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12487,9 +12487,7 @@ with pkgs;
 
   cacert = callPackage ../data/misc/cacert { };
 
-  cnspec = callPackage ../tools/security/cnspec {
-    buildGoModule = buildGo123Module;
-  };
+  cnspec = callPackage ../tools/security/cnspec { };
 
   colloid-kde = libsForQt5.callPackage ../data/themes/colloid-kde { };
 
