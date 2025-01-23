From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] ente-auth: 4.2.4 -> 4.2.8
Date: Thu, 23 Jan 2025 11:41:31 +0000
Message-ID: <376083.patch.a93d85c02231@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/a93d85c0223150884246930f97ff686be2a75156
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/ente-io/ente/releases/tag/auth-v4.2.8
(cherry picked from commit b4f2fc5c507a60d92503a2def27cfebdfb1942d5)
---
 pkgs/by-name/en/ente-auth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index 4608b66c1d03..fcd66cc8f01f 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -18,14 +18,14 @@ let
 in
 flutter324.buildFlutterApplication rec {
   pname = "ente-auth";
-  version = "4.2.4";
+  version = "4.2.8";
 
   src = fetchFromGitHub {
     owner = "ente-io";
     repo = "ente";
     sparseCheckout = [ "auth" ];
     tag = "auth-v${version}";
-    hash = "sha256-bjFCmMPD983iY6X3lFSeQXmVArSMw80yAW5D6Viwofs=";
+    hash = "sha256-1vIM2MrQF0DO+5SEzIAUeZxOks6PKs3kkTdc09aCk2A=";
   };
 
   sourceRoot = "${src.name}/auth";
