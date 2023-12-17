From: "thatlurker" <thatlurker@kuhaon.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yle-dl: 20220425 -> 20240130
Date: Sun, 17 Dec 2023 01:51:55 +0000
Message-ID: <274866.patch.7b98ed115243@nixpkgs.nixlore.dev>
In-Reply-To: <274866@nixpkgs.nixlore.dev>
References: <274866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274866/commits/7b98ed11524309a5d2c15cb730f5b0f3c7ac57fb
X-GitHub-Login: ThatLurker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yle-dl: 20220425 -> 20231214
---
 pkgs/tools/misc/yle-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/yle-dl/default.nix b/pkgs/tools/misc/yle-dl/default.nix
index 75855109e200..9a87e000e8e6 100644
--- a/pkgs/tools/misc/yle-dl/default.nix
+++ b/pkgs/tools/misc/yle-dl/default.nix
@@ -4,13 +4,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "yle-dl";
-  version = "20220830";
+  version = "20240130";
 
   src = fetchFromGitHub {
     owner = "aajanki";
     repo = "yle-dl";
     rev = version;
-    hash = "sha256-pQIe5kYsiK1tHx3hx4bgpS5UwuBrEyX3SBMLwSjxXc4=";
+    hash = "sha256-I2DP14PfeU+cDst098SXn6OVx5FKrH/KgKtVfmRPVqE=";
   };
 
   propagatedBuildInputs = with python3Packages; [
