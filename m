From: =?utf-8?q?David_Ko=C5=88a=C5=99=C3=ADk?= <dvdkon@konarici.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbeans: 20 -> 21
Date: Sun, 19 May 2024 11:29:58 +0000
Message-ID: <312867.patch.b493094c6184@nixpkgs.nixlore.dev>
In-Reply-To: <312867@nixpkgs.nixlore.dev>
References: <312867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312867/commits/b493094c6184e68cfceadc3342b8387295ccf9ff
X-GitHub-Login: dvdkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/netbeans/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/netbeans/default.nix b/pkgs/applications/editors/netbeans/default.nix
index 2159a60c0323..b61d88450148 100644
--- a/pkgs/applications/editors/netbeans/default.nix
+++ b/pkgs/applications/editors/netbeans/default.nix
@@ -3,7 +3,7 @@
 }:
 
 let
-  version = "20";
+  version = "21";
   desktopItem = makeDesktopItem {
     name = "netbeans";
     exec = "netbeans";
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
   inherit version;
   src = fetchurl {
     url = "mirror://apache/netbeans/netbeans/${version}/netbeans-${version}-bin.zip";
-    hash = "sha256-hseSusJiUqdnhIyOBtELProeMjrGdKa22h0VkbML80E=";
+    hash = "sha256-enGpaDxSaoR8H/Q7yUA9XAHFC3OePFFw/v+yqn+69/0=";
   };
 
   buildCommand = ''
