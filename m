From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/libewf-legacy/default.nix
Date: Tue, 23 Jan 2024 12:01:05 +0000
Message-ID: <283201.patch.38cf34f03ab4@nixpkgs.nixlore.dev>
In-Reply-To: <283201@nixpkgs.nixlore.dev>
References: <283201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283201/commits/38cf34f03ab4e86b9421b45747d48ed36ede53d8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit ff55b5d7e194f0cbd4c7200202934ffd4069e420)
---
 pkgs/development/libraries/libewf-legacy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libewf-legacy/default.nix b/pkgs/development/libraries/libewf-legacy/default.nix
index dd167b909f1b..4cfbceb0089c 100644
--- a/pkgs/development/libraries/libewf-legacy/default.nix
+++ b/pkgs/development/libraries/libewf-legacy/default.nix
@@ -10,8 +10,8 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "20140814";
   pname = "libewf-ewf";
+  version = "20140814";
 
   src = fetchurl {
     url = "https://github.com/libyal/libewf-legacy/releases/download/${version}/libewf-${version}.tar.gz";
