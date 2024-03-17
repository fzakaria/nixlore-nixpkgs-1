From: "tengkuizdihar" <tengkuizdihar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpadneo: 0.9.6 -> 0.9.6-unstable-2024-03-10
Date: Sun, 17 Mar 2024 17:01:22 +0000
Message-ID: <296702.patch.e0f6664a36ad@nixpkgs.nixlore.dev>
In-Reply-To: <296702@nixpkgs.nixlore.dev>
References: <296702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296702/commits/e0f6664a36ad684c055a1a2c319a8458bf67c357
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xpadneo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/xpadneo/default.nix b/pkgs/os-specific/linux/xpadneo/default.nix
index b186c90ddbd7..9c1dab893680 100644
--- a/pkgs/os-specific/linux/xpadneo/default.nix
+++ b/pkgs/os-specific/linux/xpadneo/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xpadneo";
-  version = "0.9.6";
+  version = "0.9.6-unstable-2024-03-10";
 
   src = fetchFromGitHub {
     owner = "atar-axis";
     repo = "xpadneo";
-    rev = "refs/tags/v${finalAttrs.version}";
-    sha256 = "sha256-pX9zpAGnhDLKUAKOQ5iqtK8cKEkjCqDa5v3MwYViWX4=";
+    rev = "be25f7ba836fba99def5d7bc85fcf26696a2fbf9";
+    sha256 = "sha256-l8O6rNbA7xn/zZWaccyr2M4ZkcSHxPH1ohptW+UFgxo=";
   };
 
   setSourceRoot = ''
