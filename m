From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaphor: 2.27.0 -> 3.0.0
Date: Thu, 30 Jan 2025 15:40:26 +0000
Message-ID: <378026.patch.34082efe00e4@nixpkgs.nixlore.dev>
In-Reply-To: <378026@nixpkgs.nixlore.dev>
References: <378026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378026/commits/34082efe00e453e6966a0b746ecea8aad0e1192f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gaphor/gaphor/compare/2.27.0...3.0.0

Changelog: https://github.com/gaphor/gaphor/releases/tag/3.0.0
---
 pkgs/tools/misc/gaphor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index c19cb78cecf7..4723c82a5fc6 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -30,12 +30,12 @@
 
 buildPythonApplication rec {
   pname = "gaphor";
-  version = "2.27.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MsbEeOop6Osq2Hn6CkorsXt8/bTY//QHW/uCl0FEUN4=";
+    hash = "sha256-I5n0XeZLQw4qje6gwh2aMu5Zo5tuXgESHhkR0xegaYM=";
   };
 
   pythonRelaxDeps = [ "defusedxml" ];
