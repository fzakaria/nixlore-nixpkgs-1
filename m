From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_flood-for-transmission:_2024-02-10T19-10-27_?= =?utf-8?q?=E2=86=92_2024-05-18T08-04-58?=
Date: Mon, 29 Apr 2024 01:02:45 +0000
Message-ID: <307595.patch.c755b8bc267c@nixpkgs.nixlore.dev>
In-Reply-To: <307595@nixpkgs.nixlore.dev>
References: <307595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307595/commits/c755b8bc267c866fa53d6149aa89b05a05cfa7fb
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/johman10/flood-for-transmission/compare/2024-02-10T19-10-27...2024-05-18T08-04-58
---
 .../networking/p2p/flood-for-transmission/default.nix  | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/p2p/flood-for-transmission/default.nix b/pkgs/applications/networking/p2p/flood-for-transmission/default.nix
index 2b1e554c8ed3..c4017bc61bdb 100644
--- a/pkgs/applications/networking/p2p/flood-for-transmission/default.nix
+++ b/pkgs/applications/networking/p2p/flood-for-transmission/default.nix
@@ -6,18 +6,16 @@
 
 buildNpmPackage rec {
   pname = "flood-for-transmission";
-  version = "2024-02-10T19-10-27";
+  version = "2024-05-18T08-04-58";
 
   src = fetchFromGitHub {
     owner = "johman10";
-    repo = pname;
+    repo = "flood-for-transmission";
     rev = version;
-    hash = "sha256-JhUBtjHWtfFwjOScDu+WtjE42yhWYPA6KD+kJsltbsY=";
+    hash = "sha256-/vD53tFvCBOU9i/EfogjNjCEp6BBkR6eEKWnPhCUdJk=";
   };
 
-  npmDepsHash = "sha256-VHWM0vxFKucrmoJiwYpjw7QqhBQw9rPPQVIIevp6Wn0=";
-
-  npmInstallFlags = [ "--legacy-peer-deps" ];
+  npmDepsHash = "sha256-BKr4Gm3bTFnxgv4HlPclr8+c6jDVPFFbGXvpk5t8/X4=";
 
   installPhase = ''
     runHook preInstall
