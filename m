From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] path-of-building: fix missing dependency
Date: Wed, 12 Feb 2025 19:39:13 +0000
Message-ID: <381528.patch.38000bd86b98@nixpkgs.nixlore.dev>
In-Reply-To: <381528@nixpkgs.nixlore.dev>
References: <381528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381528/commits/38000bd86b983bc492deb7ecdfe8cc87affa8729
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/path-of-building/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/path-of-building/default.nix b/pkgs/games/path-of-building/default.nix
index 0b872870022c..1e30bcc831fe 100644
--- a/pkgs/games/path-of-building/default.nix
+++ b/pkgs/games/path-of-building/default.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation {
     qtbase
     luajit
     luajit.pkgs.lua-curl
+    luajit.pkgs.luautf8
   ];
 
   installPhase = ''
