From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidcheck: unstable-2023-04-16 -> unstable-2023-08-15
Date: Mon, 16 Oct 2023 21:54:38 +0000
Message-ID: <261504.patch.384c868c30dc@nixpkgs.nixlore.dev>
In-Reply-To: <261504@nixpkgs.nixlore.dev>
References: <261504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261504/commits/384c868c30dca8fff65d3292bb383506d2336f12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rapidcheck/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/rapidcheck/default.nix b/pkgs/development/libraries/rapidcheck/default.nix
index 4d8f34f58c8c..dd8f9e337a9e 100644
--- a/pkgs/development/libraries/rapidcheck/default.nix
+++ b/pkgs/development/libraries/rapidcheck/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rapidcheck";
-  version = "unstable-2023-04-16";
+  version = "unstable-2023-08-15";
 
   src = fetchFromGitHub {
     owner = "emil-e";
     repo  = "rapidcheck";
-    rev   = "a5724ea5b0b00147109b0605c377f1e54c353ba2";
-    hash = "sha256-nq2VBDREkAOnvtdYr3m0TYNXx7mv9hbV5HZFVL2uTTg=";
+    rev   = "1c91f40e64d87869250cfb610376c629307bf77d";
+    hash = "sha256-8pBCRM1Tujjp4wLvYA056OQghXF57kewUOQ3DJM/v58=";
   };
 
   nativeBuildInputs = [ cmake ];
