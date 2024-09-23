From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] thumbdrives: 0.3.1 -> 0.3.2
Date: Mon, 23 Sep 2024 13:44:00 +0000
Message-ID: <343964.patch.50a7713ee688@nixpkgs.nixlore.dev>
In-Reply-To: <343964@nixpkgs.nixlore.dev>
References: <343964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343964/commits/50a7713ee688ffd9336af6d6d40b045662af8aec
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.sr.ht/~martijnbraam/thumbdrives/refs/0.3.2
---
 pkgs/by-name/th/thumbdrives/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thumbdrives/package.nix b/pkgs/by-name/th/thumbdrives/package.nix
index 022e7881f7ef..f4f4015c8ed4 100644
--- a/pkgs/by-name/th/thumbdrives/package.nix
+++ b/pkgs/by-name/th/thumbdrives/package.nix
@@ -16,7 +16,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "thumbdrives";
-  version = "0.3.1";
+  version = "0.3.2";
 
   format = "other";
 
@@ -24,7 +24,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "~martijnbraam";
     repo = pname;
     rev = version;
-    sha256 = "sha256-CPZKswbvsG61A6J512FOCKAntoJ0sUb2s+MKb0rO+Xw=";
+    hash = "sha256-Mh3NSEYscnzw6kjR9m0XbTygj07cIQwdyLcdLpfKi3Y=";
   };
 
   postPatch = ''
