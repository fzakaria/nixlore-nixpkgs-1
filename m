From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] netris: build with -O2
Date: Thu, 05 Dec 2024 09:59:14 +0000
Message-ID: <362028.patch.654ef1d49b5b@nixpkgs.nixlore.dev>
In-Reply-To: <362028@nixpkgs.nixlore.dev>
References: <362028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362028/commits/654ef1d49b5bb7f86127caef97baa6eed50d2493
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netris/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netris/package.nix b/pkgs/by-name/ne/netris/package.nix
index a1da31af70b2..92b4cb123922 100644
--- a/pkgs/by-name/ne/netris/package.nix
+++ b/pkgs/by-name/ne/netris/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation {
 
   configureFlags = [
     "--cc" "${stdenv.cc.targetPrefix}cc"
+    "-O2"
   ];
 
   installPhase = ''
