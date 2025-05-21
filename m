From: "Gwenn Le Bihan" <gwenn.lebihan7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jrl-cmakemodules: 0-unstable-2025-01-29 -> 0-unstable-2025-05-21
Date: Wed, 21 May 2025 13:44:25 +0000
Message-ID: <409427.patch.216cc3d03911@nixpkgs.nixlore.dev>
In-Reply-To: <409427@nixpkgs.nixlore.dev>
References: <409427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409427/commits/216cc3d03911bdcf2f284f485532cde9f7cbef12
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index ef1489066436..6ced29fe4094 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "jrl-cmakemodules";
-  version = "0-unstable-2025-01-29";
+  version = "0-unstable-2025-05-21";
 
   src = fetchFromGitHub {
     owner = "jrl-umi3218";
     repo = "jrl-cmakemodules";
-    rev = "2ede15d1cb9d66401ba96788444ad64c44ffccd8";
-    hash = "sha256-0o5DKt9BxZlAYTHp/BjzF6eJRP/d6lVlaV5P4xlzKnA=";
+    rev = "3632eb9ed43e29d7acbc5b35d30c9b2aee801702";
+    hash = "sha256-0d6l5gg829b10glmygs56f0ag6dq8jqj3bfiq16j41rb9l2p6fal";
   };
 
   nativeBuildInputs = [ cmake ];
