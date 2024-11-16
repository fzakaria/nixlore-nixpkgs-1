From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_flood-for-transmission:_2024-05-18T08-04-58_?= =?utf-8?q?=E2=86=92_2024-11-16T12-26-17?=
Date: Sat, 16 Nov 2024 20:50:15 +0000
Message-ID: <356559.patch.8cbb98b724e0@nixpkgs.nixlore.dev>
In-Reply-To: <356559@nixpkgs.nixlore.dev>
References: <356559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356559/commits/8cbb98b724e0d809c161ad155067e41d99826b5c
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/johman10/flood-for-transmission/compare/2024-05-18T08-04-58...2024-11-16T12-26-17
---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index d48b3fd46bf2..d4e4877e5af5 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "flood-for-transmission";
-  version = "2024-05-18T08-04-58";
+  version = "2024-11-16T12-26-17";
 
   src = fetchFromGitHub {
     owner = "johman10";
     repo = "flood-for-transmission";
-    rev = version;
-    hash = "sha256-/vD53tFvCBOU9i/EfogjNjCEp6BBkR6eEKWnPhCUdJk=";
+    tag = version;
+    hash = "sha256-OED2Ypi1V+wwnJ5KFVRbJAyh/oTYs90E6uhSnSwJwJU=";
   };
 
-  npmDepsHash = "sha256-BKr4Gm3bTFnxgv4HlPclr8+c6jDVPFFbGXvpk5t8/X4=";
+  npmDepsHash = "sha256-J3gRzvSXXyoS0OoLrTSV1vBSupFqky0Jt99nyz+hy1k=";
 
   strictDeps = true;
 
