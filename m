From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jemalloc: cleanup
Date: Thu, 17 Apr 2025 09:01:09 +0000
Message-ID: <399420.patch.13c988611541@nixpkgs.nixlore.dev>
In-Reply-To: <399420@nixpkgs.nixlore.dev>
References: <399420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399420/commits/13c9886115411d18d6e4b47b6ca14f148a516036
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jemalloc/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
index 05a82ccffb13..a8c5bd9c3e92 100644
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ b/pkgs/development/libraries/jemalloc/default.nix
@@ -50,8 +50,6 @@ stdenv.mkDerivation rec {
     automake
   ];
 
-  preConfigure = "";
-
   # TODO: switch to autoreconfHook when updating beyond 5.3.0
   # https://github.com/jemalloc/jemalloc/issues/2346
   configureScript = "./autogen.sh";
