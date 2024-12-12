From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlroots: 0.18.1 -> 0.18.2
Date: Thu, 12 Dec 2024 06:19:47 +0000
Message-ID: <364488.patch.8b316e7a00b5@nixpkgs.nixlore.dev>
In-Reply-To: <364488@nixpkgs.nixlore.dev>
References: <364488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364488/commits/8b316e7a00b5c9fc306eb0312b359735abae07e6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/wlroots/wlroots/-/tags/0.18.2
---
 pkgs/development/libraries/wlroots/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 1e8192dcb637..bbb6808d2538 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -160,8 +160,8 @@ rec {
   };
 
   wlroots_0_18 = generic {
-    version = "0.18.1";
-    hash = "sha256-BlI3EUoGEHdO6IBh99o/Aadct2dd7Xjc4PG0Sv+flqI=";
+    version = "0.18.2";
+    hash = "sha256-vKvMWRPPJ4PRKWVjmKKCdNSiqsQm+uQBoBnBUFElLNA=";
     extraNativeBuildInputs = [
       hwdata
     ];
