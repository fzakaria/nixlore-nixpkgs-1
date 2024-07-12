From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: 4.97.1 -> 4.98
Date: Fri, 12 Jul 2024 01:21:14 +0000
Message-ID: <326418.patch.adcc0e3c8fe9@nixpkgs.nixlore.dev>
In-Reply-To: <326418@nixpkgs.nixlore.dev>
References: <326418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326418/commits/adcc0e3c8fe9592daf264223fe61546bf1377ab5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/exim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/exim/default.nix b/pkgs/servers/mail/exim/default.nix
index 9a7c8ccd0679..26967b333eb9 100644
--- a/pkgs/servers/mail/exim/default.nix
+++ b/pkgs/servers/mail/exim/default.nix
@@ -17,11 +17,11 @@ let
   perl' = perl.withPackages (p: with p; [ FileFcntlLock ]);
 in stdenv.mkDerivation rec {
   pname = "exim";
-  version = "4.97.1";
+  version = "4.98";
 
   src = fetchurl {
     url = "https://ftp.exim.org/pub/exim/exim4/${pname}-${version}.tar.xz";
-    hash = "sha256-vXggV1CaeTWTUIUoWQYm0YXqFgzjLLNL7aJi6Zzv36k=";
+    hash = "sha256-DrwQinefkpO6S0I8IIGPmj23m2AobZarxrprhaFYUvc=";
   };
 
   enableParallelBuilding = true;
