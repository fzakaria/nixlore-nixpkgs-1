From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] golden-cheetah: 3.7-DEV2408 -> 3.7-DEV2412
Date: Sun, 22 Dec 2024 15:01:42 +0000
Message-ID: <367387.patch.b467a1108793@nixpkgs.nixlore.dev>
In-Reply-To: <367387@nixpkgs.nixlore.dev>
References: <367387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367387/commits/b467a1108793d36bd56e048c0e38fd8ff2cab807
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/golden-cheetah/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
index e6fde4b0a7a9..aced11cef618 100644
--- a/pkgs/applications/misc/golden-cheetah/default.nix
+++ b/pkgs/applications/misc/golden-cheetah/default.nix
@@ -35,13 +35,13 @@ let
 in
 mkDerivation rec {
   pname = "golden-cheetah";
-  version = "3.7-DEV2408";
+  version = "3.7-DEV2412";
 
   src = fetchFromGitHub {
     owner = "GoldenCheetah";
     repo = "GoldenCheetah";
     rev = "refs/tags/v${version}";
-    hash = "sha256-6JAdnYaKULJsc/zdcTMbCkbOCbiVtnJivEazDKL721c=";
+    hash = "sha256-0T0AK3j8R58CXkzt/ee/pTR2AxzD1ZFtO3glz/P9Z8E=";
   };
 
   buildInputs = [
