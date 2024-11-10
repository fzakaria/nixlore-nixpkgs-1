From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaphor: 2.26.0 -> 2.27.0
Date: Sun, 10 Nov 2024 19:31:31 +0000
Message-ID: <355050.patch.b387ece6331b@nixpkgs.nixlore.dev>
In-Reply-To: <355050@nixpkgs.nixlore.dev>
References: <355050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355050/commits/b387ece6331becac38b82a635efc89fb0d1c26bc
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gaphor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index edea8bcad37a..ab017fb6065a 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -28,12 +28,12 @@
 
 buildPythonApplication rec {
   pname = "gaphor";
-  version = "2.26.0";
+  version = "2.27.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-e0K5bfgPqlJh8qrAz40c/w3ANzkfa/6txuqzQDJYXfE=";
+    hash = "sha256-MsbEeOop6Osq2Hn6CkorsXt8/bTY//QHW/uCl0FEUN4=";
   };
 
   pythonRelaxDeps = [ "defusedxml" ];
