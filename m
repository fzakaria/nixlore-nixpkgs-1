From: "xtrm" <oss@xtrm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicode-emoji: 15.0 -> 15.1
Date: Sun, 12 May 2024 00:03:23 +0000
Message-ID: <310956.patch.b08eb43e2e4c@nixpkgs.nixlore.dev>
In-Reply-To: <310956@nixpkgs.nixlore.dev>
References: <310956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310956/commits/b08eb43e2e4c8c932b11ae636b2e69a320185813
X-GitHub-Login: qtdyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: xtrm <oss@xtrm.me>
---
 pkgs/data/misc/unicode-emoji/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/misc/unicode-emoji/default.nix b/pkgs/data/misc/unicode-emoji/default.nix
index ae14a27c8b7f..ae840e00466b 100644
--- a/pkgs/data/misc/unicode-emoji/default.nix
+++ b/pkgs/data/misc/unicode-emoji/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "15.0";
+  version = "15.1";
 
   fetchData = { suffix, hash }: stdenvNoCC.mkDerivation {
     pname = "unicode-emoji-${suffix}";
