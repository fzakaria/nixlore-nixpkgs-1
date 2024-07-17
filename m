From: "ThatLurker" <thatlurker@kuhaon.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yle-dl: 20240130 -> 20240706
Date: Wed, 17 Jul 2024 22:05:35 +0000
Message-ID: <328035.patch.33b45aa9f587@nixpkgs.nixlore.dev>
In-Reply-To: <328035@nixpkgs.nixlore.dev>
References: <328035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328035/commits/33b45aa9f5874393e9446cb7fbaecde8abba27d9
X-GitHub-Login: ThatLurker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aajanki/yle-dl/blob/20240706/ChangeLog
(cherry picked from commit 1ef35e5a732e80dda7836b27ae8b6d447b4a08bc)
---
 pkgs/tools/misc/yle-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/yle-dl/default.nix b/pkgs/tools/misc/yle-dl/default.nix
index 9a87e000e8e6..514bb441fd97 100644
--- a/pkgs/tools/misc/yle-dl/default.nix
+++ b/pkgs/tools/misc/yle-dl/default.nix
@@ -4,13 +4,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "yle-dl";
-  version = "20240130";
+  version = "20240706";
 
   src = fetchFromGitHub {
     owner = "aajanki";
     repo = "yle-dl";
     rev = version;
-    hash = "sha256-I2DP14PfeU+cDst098SXn6OVx5FKrH/KgKtVfmRPVqE=";
+    hash = "sha256-X5fkcJgTVGASoVvvshGWUFNzB1V4KMSKgwoxzP62mxc=";
   };
 
   propagatedBuildInputs = with python3Packages; [
