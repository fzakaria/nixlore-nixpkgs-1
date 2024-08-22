From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] xonsh: 0.18.2 -> 0.18.3
Date: Thu, 22 Aug 2024 10:52:11 +0000
Message-ID: <336519.patch.fc57e68889c4@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/fc57e68889c44794ce62fe7335c125abd0391d9b
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xonsh/xonsh/releases/tag/0.18.3
---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 4b9f6c6e3cfc..90afc4ddbcbd 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -12,7 +12,7 @@ let
 
   argset = {
     pname = "xonsh";
-    version = "0.18.2";
+    version = "0.18.3";
     pyproject = true;
 
     # PyPI package ships incomplete tests
@@ -20,7 +20,7 @@ let
       owner = "xonsh";
       repo = "xonsh";
       rev = "refs/tags/${argset.version}";
-      hash = "sha256-iTdUu2yGixWwDJICDLfzRcwgGe+xlq2CvxUeSbmDiUU=";
+      hash = "sha256-MJTsYnuFENHLDDMIWcs0IRcBmWs4XyfDWDG7AY2P6cM=";
     };
 
     nativeBuildInputs = with pythonPackages; [
