From: "Toboi" <toboi@toboidev.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] raysession: 0.14.3 -> 0.14.4
Date: Fri, 21 Mar 2025 21:39:56 +0000
Message-ID: <391956.patch.12578c0db660@nixpkgs.nixlore.dev>
In-Reply-To: <391956@nixpkgs.nixlore.dev>
References: <391956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391956/commits/12578c0db660b6ddc0ba646cf369ad660d316d74
X-GitHub-Login: Toboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/raysession/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
index cc7c0e0d5a74..fba0126b2819 100644
--- a/pkgs/applications/audio/raysession/default.nix
+++ b/pkgs/applications/audio/raysession/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonApplication rec {
   pname = "raysession";
-  version = "0.14.3";
+  version = "0.14.4";
 
   src = fetchurl {
     url = "https://github.com/Houston4444/RaySession/releases/download/v${version}/RaySession-${version}-source.tar.gz";
-    sha256 = "sha256-3+g1zdjGkxNEpyuKuxzhr2p9gkEFjYAso4fPedbjmlY=";
+    sha256 = "sha256-cr9kqZdqY6Wq+RkzwYxNrb/PLFREKUgWeVNILVUkc7A=";
   };
 
   postPatch = ''
