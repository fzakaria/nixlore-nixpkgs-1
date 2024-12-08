From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kingstvis: fix fhsenv version
Date: Sun, 08 Dec 2024 11:15:10 +0000
Message-ID: <363169.patch.6a61cccddb66@nixpkgs.nixlore.dev>
In-Reply-To: <363169@nixpkgs.nixlore.dev>
References: <363169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363169/commits/6a61cccddb66f7d279de6f5cf068edbb13be2437
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kingstvis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kingstvis/package.nix b/pkgs/by-name/ki/kingstvis/package.nix
index 0a39c66bc662..8e4da7799a26 100644
--- a/pkgs/by-name/ki/kingstvis/package.nix
+++ b/pkgs/by-name/ki/kingstvis/package.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  name = "kingstvis";
+  pname = "kingstvis";
   version = "3.6.1";
   src = fetchzip {
     url = "http://res.kingst.site/kfs/KingstVIS_v${version}.tar.gz";
@@ -21,7 +21,7 @@ let
 in
 
 buildFHSEnv {
-  inherit name;
+  inherit pname version;
 
   targetPkgs = pkgs: (with pkgs; [
     dbus
