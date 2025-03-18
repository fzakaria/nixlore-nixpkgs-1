From: "Jack Maloney" <jmmaloney4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nbstripout: 0.6.1 -> 0.8.1
Date: Tue, 18 Mar 2025 00:04:43 +0000
Message-ID: <390811.patch.fb62115dc93f@nixpkgs.nixlore.dev>
In-Reply-To: <390811@nixpkgs.nixlore.dev>
References: <390811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390811/commits/fb62115dc93fcb1aafce759881dd1ccf563fcf49
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/nbstripout/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/nbstripout/default.nix b/pkgs/applications/version-management/nbstripout/default.nix
index 6ce5b2919bb4..ca8224a5aa62 100644
--- a/pkgs/applications/version-management/nbstripout/default.nix
+++ b/pkgs/applications/version-management/nbstripout/default.nix
@@ -8,12 +8,12 @@
 }:
 
 python3.pkgs.buildPythonApplication rec {
-  version = "0.6.1";
+  version = "0.8.1";
   pname = "nbstripout";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-kGW83RSIs4bk88CB/8HUj0UTovjYv00NmiggjF2v6dM=";
+    hash = "sha256-6qyLa05yno3+Hl3ywPi6RKvFoXplRI8EgBQfgL4jC7E=";
   };
 
   # for some reason, darwin uses /bin/sh echo native instead of echo binary, so
