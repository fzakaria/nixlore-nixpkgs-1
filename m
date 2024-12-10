From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hpp2plantuml: 0.8.5 -> 0.8.6
Date: Tue, 10 Dec 2024 14:07:16 +0000
Message-ID: <363931.patch.93222392c51e@nixpkgs.nixlore.dev>
In-Reply-To: <363931@nixpkgs.nixlore.dev>
References: <363931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363931/commits/93222392c51e09dc2db45aa318c964747dbbd12e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp2plantuml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hp/hpp2plantuml/package.nix b/pkgs/by-name/hp/hpp2plantuml/package.nix
index 0bb3fe0afd74..853d938ac68c 100644
--- a/pkgs/by-name/hp/hpp2plantuml/package.nix
+++ b/pkgs/by-name/hp/hpp2plantuml/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "hpp2plantuml";
-  version = "0.8.5";
+  version = "0.8.6";
   format = "wheel";
 
   src = fetchPypi {
     inherit pname version format;
-    hash = "sha256-PfTJmBypI21AAK3sMojygQfrhnRqcMmVCW4dxGfDfQg=";
+    hash = "sha256-9FggDDOxWr4z1DBbvYLyvgs3CCguFjq3I4E9ULwL0+Q=";
   };
 
   propagatedBuildInputs = with python3Packages; [
