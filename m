From: "Clo91eaf" <Clo91eaf@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.106.0 -> 1.107.0
Date: Thu, 27 Feb 2025 14:59:10 +0000
Message-ID: <385568.patch.504d4c3e11e2@nixpkgs.nixlore.dev>
In-Reply-To: <385568@nixpkgs.nixlore.dev>
References: <385568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385568/commits/504d4c3e11e255fed287da29181a6b1bb756e31d
X-GitHub-Login: Clo91eaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Clo91eaf <Clo91eaf@qq.com>
---
 pkgs/by-name/ci/circt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index 35a7c3f224ac..fb18ced17713 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -19,12 +19,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.106.0";
+  version = "1.107.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    hash = "sha256-uVvW8Rh4qCHJrkImHEwOySxszeKHGMGiEY5zmu3tk10=";
+    hash = "sha256-mTZP/QfxMaHXfFzvfyBEGOm1fApivRY03UK9fQE2Pt4=";
     fetchSubmodules = true;
   };
 
