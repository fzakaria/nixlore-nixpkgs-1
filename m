From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pretix.plugins.stretchgoals: unstable-2023-11-27 -> 1.0.1
Date: Thu, 27 Mar 2025 05:07:58 +0000
Message-ID: <393608.patch.8cf61a370677@nixpkgs.nixlore.dev>
In-Reply-To: <393608@nixpkgs.nixlore.dev>
References: <393608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393608/commits/8cf61a370677a3d46207ba36533b5d10c316d1dd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/pretix/plugins/stretchgoals/package.nix       | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/stretchgoals/package.nix b/pkgs/by-name/pr/pretix/plugins/stretchgoals/package.nix
index afdb4616bcd1..1fe4127fcdb9 100644
--- a/pkgs/by-name/pr/pretix/plugins/stretchgoals/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/stretchgoals/package.nix
@@ -7,15 +7,15 @@
 }:
 
 buildPythonPackage {
-  pname = "pretix-avgchart";
-  version = "unstable-2023-11-27";
+  pname = "pretix-stretchgoals";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rixx";
-    repo = "pretix-avgchart";
-    rev = "219816c7ec523a5c23778523b2616ac0c835cb3a";
-    hash = "sha256-1V/0PUvStgQeBQ0v6GoofAgyPmWs3RD+v5ekmAO9vFU=";
+    repo = "pretix-stretchgoals";
+    rev = "177238920a863f71cf03f174e2841f5b630574e9";
+    hash = "sha256-Sbbxg6viRdALjZwqEmN2Js/qbMShe5xMg00jUccnhsA=";
   };
 
   build-system = [
@@ -31,7 +31,7 @@ buildPythonPackage {
 
   meta = with lib; {
     description = "Display the average ticket sales price over time";
-    homepage = "https://github.com/rixx/pretix-avgchart";
+    homepage = "https://github.com/rixx/pretix-stretchgoals";
     license = licenses.asl20;
     maintainers = with maintainers; [ hexa ];
   };
