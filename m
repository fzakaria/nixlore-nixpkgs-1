From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] playonlinux: add python dependency pyasyncore
Date: Wed, 26 Mar 2025 21:09:37 +0000
Message-ID: <393510.patch.604e688dc45e@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/604e688dc45eef535b0a6f8c94de366d9652afff
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77650561723637cce4e1ae3eeb784825828792ab)
---
 pkgs/applications/misc/playonlinux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
index 92b29ee71736..747a6eb4fd2a 100644
--- a/pkgs/applications/misc/playonlinux/default.nix
+++ b/pkgs/applications/misc/playonlinux/default.nix
@@ -64,6 +64,7 @@ let
     wxpython
     setuptools
     natsort
+    pyasyncore
   ]);
 
 in stdenv.mkDerivation {
