From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mlterm: 3.9.3 -> 3.9.3-unstable-2025-01-07
Date: Wed, 08 Jan 2025 03:03:10 +0000
Message-ID: <372012.patch.388a2bf7b661@nixpkgs.nixlore.dev>
In-Reply-To: <372012@nixpkgs.nixlore.dev>
References: <372012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372012/commits/388a2bf7b66188d18ed101791a3a406a5b89794b
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix compile issue in mlterm 3.9.3 by updating to latest.
---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 5413ee142692..864b0ec47d55 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -101,13 +101,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mlterm";
-  version = "3.9.3";
+  version = "3.9.3-unstable-2025-01-07";
 
   src = fetchFromGitHub {
     owner = "arakiken";
     repo = "mlterm";
-    rev = finalAttrs.version;
-    sha256 = "sha256-gfs5cdwUUwSBWwJJSaxrQGWJvLkI27RMlk5QvDALEDg=";
+    rev = "83962a55e42e6507c4ec94d905249782f394feb1";
+    hash = "sha256-qP4gxY7vws+45SJzch5jArxim+0sdob63o/nLCG4EF0=";
   };
 
   nativeBuildInputs =
