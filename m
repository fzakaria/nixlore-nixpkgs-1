From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/50] trufflehog: unpin go
Date: Wed, 19 Feb 2025 09:48:22 +0000
Message-ID: <383299.patch.620cdef87afb@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/620cdef87afb5bac4655dae17af2a34dea5cb18e
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b01924c8503..2a06d9a7242e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17884,9 +17884,7 @@ with pkgs;
 
   touchosc = callPackage ../applications/audio/touchosc { };
 
-  trufflehog = callPackage ../tools/security/trufflehog {
-    buildGoModule = buildGo123Module;
-  };
+  trufflehog = callPackage ../tools/security/trufflehog { };
 
   unityhub = callPackage ../development/tools/unityhub { };
 
