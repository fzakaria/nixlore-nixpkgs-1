From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfec: 1.4.2.9 -> 1.4.2.11
Date: Fri, 09 Aug 2024 21:04:53 +0000
Message-ID: <333534.patch.9f8b4031ad9e@nixpkgs.nixlore.dev>
In-Reply-To: <333534@nixpkgs.nixlore.dev>
References: <333534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333534/commits/9f8b4031ad9e328c96c62cba450ce1ebc093295c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/roc-streaming/openfec/releases/tag/v1.4.2.10
- https://github.com/roc-streaming/openfec/releases/tag/v1.4.2.11
---
 pkgs/development/libraries/openfec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openfec/default.nix b/pkgs/development/libraries/openfec/default.nix
index 35ce5806aea7..964f5d86f672 100644
--- a/pkgs/development/libraries/openfec/default.nix
+++ b/pkgs/development/libraries/openfec/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "openfec";
-  version = "1.4.2.9";
+  version = "1.4.2.11";
 
   src = fetchzip {
     url = "https://github.com/roc-streaming/openfec/archive/refs/tags/v${version}.tar.gz";
-    hash = "sha256-A/U9Nh8tspRoT3bYePJLUrNa9jxiL0r2Xaf64wWbmVA=";
+    hash = "sha256-lBR8vz8whEdPVHAGVq9eRriKtmS5tUAvtoyXwO4AuEs=";
   };
 
   outputs = [ "out" "dev" ];
