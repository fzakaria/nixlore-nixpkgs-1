From: "Samuel Nilsson" <samuel@samuelnilsson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowlarr: 1.10.5.4116 -> 1.11.4.4173
Date: Mon, 08 Jan 2024 19:52:52 +0000
Message-ID: <279666.patch.b6c1b7d04df3@nixpkgs.nixlore.dev>
In-Reply-To: <279666@nixpkgs.nixlore.dev>
References: <279666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279666/commits/b6c1b7d04df3185c3217e544b79c503cbad8471e
X-GitHub-Login: samuelnilsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Prowlarr/Prowlarr/releases/tag/v1.11.4.4173
---
 pkgs/servers/prowlarr/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/prowlarr/default.nix b/pkgs/servers/prowlarr/default.nix
index a2fca49db2d3..8a6df5973c44 100644
--- a/pkgs/servers/prowlarr/default.nix
+++ b/pkgs/servers/prowlarr/default.nix
@@ -21,15 +21,15 @@ let
   }.${stdenv.hostPlatform.system} or unsupported;
 
   hash = {
-    aarch64-darwin = "sha256-l2HS1/HoKYf93qKxfMU80J3QOXjMRtX2A9hJm8E2Kh4=";
-    aarch64-linux = "sha256-ab5xavO2TVL1j9vqNv97bgAmQLZQJxnbam08DzdgDVE=";
-    x86_64-darwin = "sha256-nXas2i2eq7qdTFV0S+F5sPuqzSwE4qeJ+ms4fcJgZmQ=";
-    x86_64-linux = "sha256-HltmiQSJSwoW5+iEiXlJiCWwKRmuxDBcPbvOkJwLQXA=";
+    aarch64-darwin = "sha256-qe+NdHbbAuKevb3ExiLOQRGJiyEGn2tV+lqLvbjDh8Q=";
+    aarch64-linux = "sha256-1VylS5hXSHzHZCoscEQrjJwc6Z1/W3YXt2/CRc72TTA=";
+    x86_64-darwin = "sha256-y3nw8I8JqsNaRwGcqS8/b5xTd34nk1xJGpMBewxGFcI=";
+    x86_64-linux = "sha256-ARtixZAR4tlAJry6maYWiZiYNQl7dGVAlhvcCJGxXBs=";
   }.${stdenv.hostPlatform.system} or unsupported;
 
 in stdenv.mkDerivation rec {
   inherit pname;
-  version = "1.10.5.4116";
+  version = "1.11.4.4173";
 
   src = fetchurl {
     url = "https://github.com/Prowlarr/Prowlarr/releases/download/v${version}/Prowlarr.master.${version}.${os}-core-${arch}.tar.gz";
