From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_podman:_5.4.1_=E2=86=92_5.5.1?=
Date: Mon, 19 May 2025 05:21:17 +0000
Message-ID: <408599.patch.70684a74edbd@nixpkgs.nixlore.dev>
In-Reply-To: <408599@nixpkgs.nixlore.dev>
References: <408599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408599/commits/70684a74edbd82ac729515aabd02a10957e79905
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/containers/podman/releases/tag/v5.5.1

This version bumped the purego dependency to v0.8.3 [1], which fixes
compilation on x86_64-darwin with Go 1.24.3.

[1]: https://github.com/containers/podman/commit/5a647f154ecb71ca93feb2fa348aa2dd308766da
---
 pkgs/by-name/po/podman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 7224359cb18b..bd17a5ad11ab 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -74,13 +74,13 @@ let
 in
 buildGoModule rec {
   pname = "podman";
-  version = "5.4.1";
+  version = "5.5.1";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman";
     rev = "v${version}";
-    hash = "sha256-RirMBb45KeBLdBJrRa86WxI4FiXdBar+RnVQ2ezEEYc=";
+    hash = "sha256-/dGFDwjAAc1D88VslVDolf2YVPZ9cHUCQjdaEreQSE0=";
   };
 
   patches = [
