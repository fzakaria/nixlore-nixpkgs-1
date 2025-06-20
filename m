From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cwtch-ui: pin in flutter329
Date: Fri, 20 Jun 2025 17:20:11 +0000
Message-ID: <418484.patch.6caf67511ea7@nixpkgs.nixlore.dev>
In-Reply-To: <418484@nixpkgs.nixlore.dev>
References: <418484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418484/commits/6caf67511ea7cbf255ca8875af928dd03d8d18f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 348f6516190fd4cd1f019c279a41988ad5d23ae8)
---
 pkgs/by-name/cw/cwtch-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
index 957ff202c818..97199ed5092f 100644
--- a/pkgs/by-name/cw/cwtch-ui/package.nix
+++ b/pkgs/by-name/cw/cwtch-ui/package.nix
@@ -1,7 +1,7 @@
 {
   cwtch,
   fetchgit,
-  flutter,
+  flutter329,
   lib,
   tor,
 }:
@@ -10,7 +10,7 @@ let
     tor
   ];
 in
-flutter.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "cwtch-ui";
   version = "1.15.5";
   # This Gitea instance has archive downloads disabled, so: fetchgit
