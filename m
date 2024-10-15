From: "nixupp" <nixos@supporter.addy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaxlib: update cudaSupport hash
Date: Tue, 15 Oct 2024 20:54:39 +0000
Message-ID: <348883.patch.fcee606b3550@nixpkgs.nixlore.dev>
In-Reply-To: <348883@nixpkgs.nixlore.dev>
References: <348883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348883/commits/fcee606b3550402250b21ba356baa77df0100b60
X-GitHub-Login: nixupp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #346686
Closes: #347928
---
 pkgs/development/python-modules/jaxlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index 37adb949228a..2489c2b15be3 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -374,7 +374,7 @@ let
       sha256 =
         (
           if cudaSupport then
-            { x86_64-linux = "sha256-VGNMf5/DgXbgsu1w5J1Pmrukw+7UO31BNU+crKVsX5k="; }
+            { x86_64-linux = "sha256-IjsUIfCLcZiAdwNAmM1ul0dxT6XAHpQCDNFnjIPp1gc="; }
           else
             {
               x86_64-linux = "sha256-R5Bm+0GYN1zJ1aEUBW76907MxYKAIawHHJoIb1RdsKE=";
