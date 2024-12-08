From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cwtch-ui: remove useless zenity
Date: Sun, 08 Dec 2024 23:48:01 +0000
Message-ID: <363407.patch.0d460350cafd@nixpkgs.nixlore.dev>
In-Reply-To: <363407@nixpkgs.nixlore.dev>
References: <363407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363407/commits/0d460350cafd072e8864e60f5cdd91724290ca23
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwtch-ui/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
index 7a05aa76b53e..88bcf61439d5 100644
--- a/pkgs/by-name/cw/cwtch-ui/package.nix
+++ b/pkgs/by-name/cw/cwtch-ui/package.nix
@@ -4,12 +4,10 @@
   flutter,
   lib,
   tor,
-  zenity,
 }:
 let
   runtimeBinDependencies = [
     tor
-    zenity
   ];
 in
 flutter.buildFlutterApplication rec {
