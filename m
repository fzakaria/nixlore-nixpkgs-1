From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] druid: 31.0.0 -> 32.0.0
Date: Wed, 19 Mar 2025 12:01:04 +0000
Message-ID: <391263.patch.ca06613ea7e4@nixpkgs.nixlore.dev>
In-Reply-To: <391263@nixpkgs.nixlore.dev>
References: <391263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391263/commits/ca06613ea7e4a5d7cf6ea5328727ece93e4780b5
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/apache/druid/releases/tag/druid-32.0.0 and
https://github.com/apache/druid/releases/tag/druid-31.0.1 for the
changes.
---
 pkgs/by-name/dr/druid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
index b64655fae3e8..4265d4fe4637 100644
--- a/pkgs/by-name/dr/druid/package.nix
+++ b/pkgs/by-name/dr/druid/package.nix
@@ -20,11 +20,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "apache-druid";
-  version = "31.0.0";
+  version = "32.0.0";
 
   src = fetchurl {
     url = "mirror://apache/druid/${finalAttrs.version}/apache-druid-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-xppAoKNS/qB8WVMwBPxxHbOy5uDGl3IxrCWV1T+YQkE=";
+    hash = "sha256-JeHmraWOQNjaVYyhYQesBrwLHAqnqsEG6it6quj3K3I=";
   };
 
   dontBuild = true;
