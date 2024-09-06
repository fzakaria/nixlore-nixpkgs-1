From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fasmg: j27m -> kd3c
Date: Fri, 06 Sep 2024 22:28:41 +0000
Message-ID: <340207.patch.58157652bcbf@nixpkgs.nixlore.dev>
In-Reply-To: <340207@nixpkgs.nixlore.dev>
References: <340207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340207/commits/58157652bcbf2380ed392298eb0ef963d8d417da
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fasmg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/fasmg/default.nix b/pkgs/development/compilers/fasmg/default.nix
index b62c114c77e4..e98715795458 100644
--- a/pkgs/development/compilers/fasmg/default.nix
+++ b/pkgs/development/compilers/fasmg/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fasmg";
-  version = "j27m";
+  version = "kd3c";
 
   src = fetchzip {
     url = "https://flatassembler.net/fasmg.${version}.zip";
-    sha256 = "0qmklb24n3r0my2risid8r61pi88gqrvm1c0xvyd0bp1ans6d7zd";
+    sha256 = "sha256-duxune/UjXppKf/yWp7y85rpBn4EIC6JcZPNDhScsEA=";
     stripRoot = false;
   };
 
