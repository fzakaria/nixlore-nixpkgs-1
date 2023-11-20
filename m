From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] nim: 1.6.14 -> 2.0.0
Date: Mon, 20 Nov 2023 10:30:32 +0000
Message-ID: <268685.patch.7eaa7ce7d26a@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/7eaa7ce7d26acd81940bb8eab76069e805b27c5f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default compiler used by buildNimPackage is already version 2.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d12f5efebd5..2423109e6f5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16791,7 +16791,7 @@ with pkgs;
   inherit (callPackages ../development/compilers/nim
                         { inherit (darwin) Security;  }
           ) nim-unwrapped-1 nim-unwrapped-2 nim1 nim2;
-  nim = nim1;
+  nim = nim2;
   buildNimPackage = callPackage ../development/compilers/nim/build-nim-package.nix { };
   nimOverrides = callPackage ./nim-overrides.nix { };
 
