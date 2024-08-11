From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recyclarr: fix passthru.tests
Date: Sun, 11 Aug 2024 20:49:11 +0000
Message-ID: <333983.patch.92e6575c9a81@nixpkgs.nixlore.dev>
In-Reply-To: <333983@nixpkgs.nixlore.dev>
References: <333983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333983/commits/92e6575c9a810392043984116384a1b6012b62a0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/recyclarr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/video/recyclarr/default.nix b/pkgs/tools/video/recyclarr/default.nix
index aef05e2a731f..532a59a65667 100644
--- a/pkgs/tools/video/recyclarr/default.nix
+++ b/pkgs/tools/video/recyclarr/default.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation rec {
     updateScript = ./update.sh;
     tests.version = testers.testVersion {
       package = recyclarr;
+      version = "v${version}";
     };
   };
 
