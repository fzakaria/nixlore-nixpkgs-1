From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd-jgrpp: 0.60.0 -> 0.60.2
Date: Sun, 14 Jul 2024 07:12:13 +0000
Message-ID: <327040.patch.53fd50c989b2@nixpkgs.nixlore.dev>
In-Reply-To: <327040@nixpkgs.nixlore.dev>
References: <327040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327040/commits/53fd50c989b21f020bf9188cea60cc906b84b579
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/jgrpp.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openttd/jgrpp.nix b/pkgs/games/openttd/jgrpp.nix
index 396d756a6788..648d7917ed77 100644
--- a/pkgs/games/openttd/jgrpp.nix
+++ b/pkgs/games/openttd/jgrpp.nix
@@ -2,13 +2,13 @@
 
 openttd.overrideAttrs (oldAttrs: rec {
   pname = "openttd-jgrpp";
-  version = "0.60.0";
+  version = "0.60.2";
 
   src = fetchFromGitHub rec {
     owner = "JGRennison";
     repo = "OpenTTD-patches";
     rev = "jgrpp-${version}";
-    hash = "sha256-R8zpEK9XRQIEOvPe597dgn0R3L5m4rx7GzP6B1Qr4EE=";
+    hash = "sha256-VitTMmiReoyE9FPRoCZTC5PXku19e2dO8OVRWyeCQ+4=";
   };
 
   buildInputs = oldAttrs.buildInputs ++ [ zstd ];
