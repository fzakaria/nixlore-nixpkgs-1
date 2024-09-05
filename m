From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmpi: remove redundant input
Date: Thu, 05 Sep 2024 08:17:47 +0000
Message-ID: <339736.patch.2852a1839931@nixpkgs.nixlore.dev>
In-Reply-To: <339736@nixpkgs.nixlore.dev>
References: <339736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339736/commits/2852a1839931e32378183070953942c87d19f45e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmpi/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmpi/package.nix b/pkgs/by-name/tm/tmpi/package.nix
index 3282d9114de2..f745ce52e748 100644
--- a/pkgs/by-name/tm/tmpi/package.nix
+++ b/pkgs/by-name/tm/tmpi/package.nix
@@ -5,7 +5,6 @@
 , mpich
 , tmux
 , reptyr
-, autoconf
 , makeWrapper
 }:
 
@@ -23,7 +22,6 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ mpi mpich reptyr tmux ];
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ autoconf ];
 
   installPhase = ''
     runHook preInstall
