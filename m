From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pretix.plugins.servicefees: 1.14.0 -> 1.14.1
Date: Fri, 27 Jun 2025 23:20:22 +0000
Message-ID: <420653.patch.df89e00febff@nixpkgs.nixlore.dev>
In-Reply-To: <420653@nixpkgs.nixlore.dev>
References: <420653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420653/commits/df89e00febff6143fbd2adeb548a294b2e6adebe
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-servicefees/compare/refs/tags/v1.14.0...refs/tags/v1.14.1
---
 pkgs/by-name/pr/pretix/plugins/servicefees/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
index 66a342d92aaf..4a54e9b368fc 100644
--- a/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-servicefees";
-  version = "1.14.0";
+  version = "1.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-servicefees";
     tag = "v${version}";
-    hash = "sha256-PsVItCBFJ4dRdRY2jKJ7aErYx/bhxKQtDsiJbyXsNKk=";
+    hash = "sha256-iceFpmuWlq4LnZpG57d4Fwx9bXJDGwx+ox58s8oxupU=";
   };
 
   build-system = [
