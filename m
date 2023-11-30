From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] crossguid: pin back to gcc12Stdenv
Date: Thu, 30 Nov 2023 04:14:41 +0000
Message-ID: <271101.patch.b5a29130565b@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/b5a29130565badbf3ee1c4c3718777c2d8e6f6ba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffd726048e52..c12bd4f18d9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21006,7 +21006,9 @@ with pkgs;
 
   crocoddyl = callPackage ../development/libraries/crocoddyl { };
 
-  crossguid = callPackage ../development/libraries/crossguid { };
+  crossguid = callPackage ../development/libraries/crossguid {
+    stdenv = gcc12Stdenv;
+  };
 
   cryptopp = callPackage ../development/libraries/crypto++ { };
 
