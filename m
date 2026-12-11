From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartgit: 26.2.027 -> 26.2.030
Date: Fri, 11 Dec 2026 19:51:44 +0000
Message-ID: <600982.patch.964dde3e2bcf@nixpkgs.nixlore.dev>
In-Reply-To: <600982@nixpkgs.nixlore.dev>
References: <600982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600982/commits/964dde3e2bcfb1e2577cda92d25618fab0f2a1b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 7abc49aa4916..608fd111749b 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartgit";
-  version = "26.2.027";
+  version = "26.2.030";
 
   src = fetchurl {
     url = "https://download.smartgit.dev/smartgit/smartgit-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }-no-git-linux-amd64.tar.gz";
-    hash = "sha256-xabytmFLXAfJMcGnXLi7LLleyI7fR/5bpwbXjrbMFVQ=";
+    hash = "sha256-dEL4rzV1m7inzM7za1kmqQHlTtUsU0QMovl8nVCylvg=";
   };
 
   nativeBuildInputs = [
