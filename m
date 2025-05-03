From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2: 0.6.9 -> 0.7.0
Date: Sat, 03 May 2025 05:23:39 +0000
Message-ID: <403820.patch.29c133a7cb18@nixpkgs.nixlore.dev>
In-Reply-To: <403820@nixpkgs.nixlore.dev>
References: <403820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403820/commits/29c133a7cb1802d31fe8912b6422830efa3d4531
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/terrastruct/d2/releases/tag/v0.7.0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/d2/d2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index 59660722c989..922fed3a9725 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -10,16 +10,16 @@
 
 buildGo123Module rec {
   pname = "d2";
-  version = "0.6.9";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "terrastruct";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-Z+RC3wXqplGxaECIpHDiV8giWItvE5KFh3N+mwVL6HU=";
+    hash = "sha256-RlQRf/ueYCbanXXA8tAftQ/9JKkH0QwT4+7Vlwtlnp8=";
   };
 
-  vendorHash = "sha256-ujyPfQx9FyMq5GBRquBHxcQ47R72RP6g2/rqLICDdWM=";
+  vendorHash = "sha256-STiIS0BRHypNujKNtNb77IXBDdeHVl/uGjVFubJrDc8=";
 
   excludedPackages = [ "./e2etests" ];
 
