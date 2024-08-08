From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Test with gcc12
Date: Thu, 08 Aug 2024 16:24:31 +0000
Message-ID: <333258.patch.839df50fa8bd@nixpkgs.nixlore.dev>
In-Reply-To: <333258@nixpkgs.nixlore.dev>
References: <333258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333258/commits/839df50fa8bdd7f75262d1ef6992033528208d35
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20d9b6d7a683..9dac3f9abe3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25596,7 +25596,7 @@ with pkgs;
         buildPlatform = old.buildPlatform // { darwinMinVersion = "10.14"; };
         targetPlatform = old.targetPlatform // { darwinMinVersion = "10.14"; };
       }) else
-      if stdenv.cc.isClang then llvmPackages.stdenv else gcc11Stdenv;
+      if stdenv.cc.isClang then llvmPackages.stdenv else gcc12Stdenv;
   };
 
   immudb = callPackage ../servers/nosql/immudb { };
