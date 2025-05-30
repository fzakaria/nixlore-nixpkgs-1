From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pretix.plugins.servicefees: 1.13.1 -> 1.14.0
Date: Fri, 30 May 2025 16:05:48 +0000
Message-ID: <412394.patch.e9a830abba09@nixpkgs.nixlore.dev>
In-Reply-To: <412394@nixpkgs.nixlore.dev>
References: <412394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412394/commits/e9a830abba098e8cf55f4cff3ade863c3885ceef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-servicefees/compare/refs/tags/v1.13.1...refs/tags/v1.14.0
---
 pkgs/by-name/pr/pretix/plugins/servicefees/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
index 918b41d57dba..66a342d92aaf 100644
--- a/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-servicefees";
-  version = "1.13.1";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-servicefees";
     tag = "v${version}";
-    hash = "sha256-oZXJd7Pj9dPfSZ1FqTxT6FlNA8cJDWIPPLS8nN+l7ZM=";
+    hash = "sha256-PsVItCBFJ4dRdRY2jKJ7aErYx/bhxKQtDsiJbyXsNKk=";
   };
 
   build-system = [
