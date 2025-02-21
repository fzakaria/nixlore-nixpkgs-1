From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiojellyfin: 0.13.0 -> 0.14.1
Date: Fri, 21 Feb 2025 00:57:47 +0000
Message-ID: <383796.patch.f998a07d73b0@nixpkgs.nixlore.dev>
In-Reply-To: <383796@nixpkgs.nixlore.dev>
References: <383796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383796/commits/f998a07d73b057ee168f9b08fa61bdde501a6631
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Jc2k/aiojellyfin/blob/v0.14.1/CHANGELOG.md
---
 pkgs/development/python-modules/aiojellyfin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiojellyfin/default.nix b/pkgs/development/python-modules/aiojellyfin/default.nix
index 20241ad0064d..6db4d9c66c59 100644
--- a/pkgs/development/python-modules/aiojellyfin/default.nix
+++ b/pkgs/development/python-modules/aiojellyfin/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "aiojellyfin";
-  version = "0.13.0";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Jc2k";
     repo = "aiojellyfin";
     tag = "v${version}";
-    hash = "sha256-M9GsXcm2PM3blkMBMrjyagzcWpyt/WqMeM8xU/KNPks=";
+    hash = "sha256-C2jIP2q+1z6iQoK18jRVaFKXtxyF1RXZMtXWakx7qO0=";
   };
 
   build-system = [ setuptools ];
