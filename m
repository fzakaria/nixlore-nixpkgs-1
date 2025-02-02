From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pretix.plugins.mollie: 2.2.1 -> 2.2.2
Date: Sun, 02 Feb 2025 01:31:13 +0000
Message-ID: <378701.patch.7f1052a12c58@nixpkgs.nixlore.dev>
In-Reply-To: <378701@nixpkgs.nixlore.dev>
References: <378701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378701/commits/7f1052a12c58a9e942981d952dc3b0a91fe1025e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-mollie/compare/refs/tags/v2.2.1...v2.2.2
---
 pkgs/by-name/pr/pretix/plugins/mollie.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/mollie.nix b/pkgs/by-name/pr/pretix/plugins/mollie.nix
index da15098b01d2..e843a85c9329 100644
--- a/pkgs/by-name/pr/pretix/plugins/mollie.nix
+++ b/pkgs/by-name/pr/pretix/plugins/mollie.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-mollie";
-  version = "2.2.1";
+  version = "2.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-mollie";
     tag = "v${version}";
-    hash = "sha256-utrdFrE4XHDTi/45gUTFarD+PQoGIHc4gTkDR8dGu40=";
+    hash = "sha256-yc4t+XtHk7u3KcfeS+0CSTrBJ6e6SyLRpaQBHAKYVvo=";
   };
 
   build-system = [
