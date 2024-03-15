From: "Maximilian Huber" <gh@maxhbr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segger-jlink: fix wrong hash (#296100)
Date: Fri, 15 Mar 2024 08:33:41 +0000
Message-ID: <296103.patch.7d3c726d95ab@nixpkgs.nixlore.dev>
In-Reply-To: <296103@nixpkgs.nixlore.dev>
References: <296103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296103/commits/7d3c726d95abf08d5b6989c86c3f88a1b17e73bf
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Huber <gh@maxhbr.de>
---
 pkgs/by-name/se/segger-jlink/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
index 074f687f35f0..a493075db9b1 100755
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ b/pkgs/by-name/se/segger-jlink/package.nix
@@ -15,7 +15,7 @@ let
   supported = {
     x86_64-linux = {
       name = "x86_64";
-      hash = "sha256-CELUteYzy0oMxDonOot+DR5MgGjSRwLgRCbJRAaS/EY=";
+      hash = "sha256-xo7QpRG3ueZkvknkpXpYmn/eMLj6e2mGoaN7ZdbDQgU=";
     };
     i686-linux = {
       name = "i386";
