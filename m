From: "Martin Eek Gerhardsen" <Martin.Eek.Gerhardsen@sintef.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskchampion-sync-server: 0.4.1-unstable-2024-04-08 -> 0.4.1-unstable-2024-08-20
Date: Wed, 21 Aug 2024 07:04:38 +0000
Message-ID: <336279.patch.dd9f7afbb31b@nixpkgs.nixlore.dev>
In-Reply-To: <336279@nixpkgs.nixlore.dev>
References: <336279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336279/commits/dd9f7afbb31ba922fea71d7ae8505f80a70b1677
X-GitHub-Login: martiege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskchampion-sync-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/taskchampion-sync-server/package.nix b/pkgs/by-name/ta/taskchampion-sync-server/package.nix
index 8ddefa8374c1..74939e0a73d9 100644
--- a/pkgs/by-name/ta/taskchampion-sync-server/package.nix
+++ b/pkgs/by-name/ta/taskchampion-sync-server/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "taskchampion-sync-server";
-  version = "0.4.1-unstable-2024-04-08";
+  version = "0.4.1-unstable-2024-08-20";
   src = fetchFromGitHub {
       owner = "GothenburgBitFactory";
       repo = "taskchampion-sync-server";
-      rev = "31cb732f0697208ef9a8d325a79688612087185a";
+      rev = "af918bdf0dea7f7b6e920680c947fc37b37ffffb";
       fetchSubmodules = false;
-      sha256 = "sha256-CUgXJcrCOenbw9ZDFBody5FAvpT1dsZBojJk3wOv9U4=";
+      sha256 = "sha256-BTGD7hZysmOlsT2W+gqj8+Sj6iBN9Jwiyzq5D03PDzM=";
     };
 
-  cargoHash = "sha256-TpShnVQ2eFNLXJzOTlWVaLqT56YkP4zCGCf3yVtNcvI=";
+  cargoHash = "sha256-/HfkE+R8JoNGkCCNQpE/JjGSqPHvjCPnTjOFPCFfJ7A=";
 
   # cargo tests fail when checkType="release" (default)
   checkType = "debug";
