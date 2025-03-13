From: "Jean Helou" <jean@xn--gml-cma.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zettlr 3.2.0 -> 3.4.3
Date: Thu, 13 Mar 2025 08:37:22 +0000
Message-ID: <389458.patch.18b3d1e98a17@nixpkgs.nixlore.dev>
In-Reply-To: <389458@nixpkgs.nixlore.dev>
References: <389458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389458/commits/18b3d1e98a17d437fd5d2f02bd7d59e3459becf7
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zettlr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zettlr/default.nix b/pkgs/applications/misc/zettlr/default.nix
index 7ac5133d11b9..e84b1a93af97 100644
--- a/pkgs/applications/misc/zettlr/default.nix
+++ b/pkgs/applications/misc/zettlr/default.nix
@@ -2,7 +2,7 @@
 
 builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
   zettlr = {
-    version = "3.2.0";
-    hash = "sha256-gttDGWFJ/VmOyqgOSKnCqqPtNTKJd1fmDpa0ZAX3xc8=";
+    version = "3.4.3";
+    hash = "sha256-Xb9zszbkHWAaIcu74EGQH0PVbuXIZXH/dja1F1Hkx1c=";
   };
 }
