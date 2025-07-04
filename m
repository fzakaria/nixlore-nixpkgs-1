From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twilio-cli: 6.0.0 -> 6.0.1
Date: Fri, 04 Jul 2025 11:04:12 +0000
Message-ID: <422383.patch.0756fed1cb25@nixpkgs.nixlore.dev>
In-Reply-To: <422383@nixpkgs.nixlore.dev>
References: <422383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422383/commits/0756fed1cb25e25a79ffa666eca5338bab9efc9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twilio-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twilio-cli/package.nix b/pkgs/by-name/tw/twilio-cli/package.nix
index 1bfc3d3e3f0b..0e3bc3badf43 100644
--- a/pkgs/by-name/tw/twilio-cli/package.nix
+++ b/pkgs/by-name/tw/twilio-cli/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "twilio-cli";
-  version = "6.0.0";
+  version = "6.0.1";
 
   src = fetchzip {
     url = "https://twilio-cli-prod.s3.amazonaws.com/twilio-v${finalAttrs.version}/twilio-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-Trg5UIySxPbwDoXYF4xNSVjP2xXqBVxMHEqOdzpIiaI=";
+    hash = "sha256-kf9CuEEvjoOsq0P94YoYfDbvVxwjMAjqKp+u7v68PZU=";
   };
 
   buildInputs = [ nodejs-slim ];
