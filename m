From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kamailio: 5.7.2 -> 5.7.3
Date: Thu, 23 Nov 2023 15:54:32 +0000
Message-ID: <269455.patch.c59b67fde03e@nixpkgs.nixlore.dev>
In-Reply-To: <269455@nixpkgs.nixlore.dev>
References: <269455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269455/commits/c59b67fde03e497104030ff877650adc01866979
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sip/kamailio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sip/kamailio/default.nix b/pkgs/servers/sip/kamailio/default.nix
index 22260a43b573..5fd4a63281c0 100644
--- a/pkgs/servers/sip/kamailio/default.nix
+++ b/pkgs/servers/sip/kamailio/default.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kamailio";
-  version = "5.7.2";
+  version = "5.7.3";
 
   src = fetchurl {
     url = "https://www.kamailio.org/pub/kamailio/${finalAttrs.version}/src/kamailio-${finalAttrs.version}_src.tar.gz";
-    hash = "sha256-csmgZ9qNb6kg03N9mM1/ZsMh+Ay+EHbi1aOStCJQMSI=";
+    hash = "sha256-x6YgsDl05OBNQZ4Iancf0Leo4mnz1pwZocZghaSY/Yw=";
   };
 
   buildInputs = [
