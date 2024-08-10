From: "Xaver106" <xaver10610@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticktick: 2.0.30 -> 6.0.0
Date: Sat, 10 Aug 2024 19:04:38 +0000
Message-ID: <333754.patch.78132ff6bc09@nixpkgs.nixlore.dev>
In-Reply-To: <333754@nixpkgs.nixlore.dev>
References: <333754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333754/commits/78132ff6bc09950c9815054232b58d3e97a99490
X-GitHub-Login: Xaver106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/ticktick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
index 2e2a8a0d7ac1..6d1876082917 100644
--- a/pkgs/applications/office/ticktick/default.nix
+++ b/pkgs/applications/office/ticktick/default.nix
@@ -15,11 +15,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ticktick";
-  version = "2.0.30";
+  version = "6.0.0";
 
   src = fetchurl {
     url = "https://d2atcrkye2ik4e.cloudfront.net/download/linux/linux_deb_x64/ticktick-${finalAttrs.version}-amd64.deb";
-    hash = "sha256-oo1ssIU6nYMBoEc888xAiTS7PHuEkoaC7KsPRTwL0ZA=";
+    hash = "sha256-yoskJ7v0RgRZ16gs9UY1xf/PunLoFkNGKmVMkPJDPmM=";
   };
 
   nativeBuildInputs = [
