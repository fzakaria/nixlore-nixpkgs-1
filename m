From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/50] atlas: unpin go
Date: Wed, 19 Feb 2025 09:48:09 +0000
Message-ID: <383299.patch.6f97c4669bc8@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/6f97c4669bc8c3204f9323b466f805f296190232
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5366a3c7a412..457c2f380ede 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1906,9 +1906,7 @@ with pkgs;
 
   asmrepl = callPackage ../development/interpreters/asmrepl { };
 
-  atlas = callPackage ../by-name/at/atlas/package.nix {
-    buildGoModule = buildGo123Module;
-  };
+  atlas = callPackage ../by-name/at/atlas/package.nix { };
 
   avahi = callPackage ../development/libraries/avahi { };
 
