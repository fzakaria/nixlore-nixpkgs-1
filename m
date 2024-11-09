From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfive: 0-unstable-2024-06-23 -> 0-unstable-2024-10-10
Date: Sat, 09 Nov 2024 00:32:27 +0000
Message-ID: <354646.patch.7b6062b13d9e@nixpkgs.nixlore.dev>
In-Reply-To: <354646@nixpkgs.nixlore.dev>
References: <354646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354646/commits/7b6062b13d9e4bcb3a8a4911f4b78035c2f9df4c
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfive/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
index 490f695fc101..9e71c5beaa5b 100644
--- a/pkgs/development/libraries/libfive/default.nix
+++ b/pkgs/development/libraries/libfive/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "libfive";
-  version = "0-unstable-2024-06-23";
+  version = "0-unstable-2024-10-10";
 
   src = fetchFromGitHub {
     owner = "libfive";
     repo = "libfive";
-    rev = "302553e6aa6ca3cb13b2a149f57b6182ce2406dd";
-    hash = "sha256-8J0Pe3lmZCg2YFffmIynxW35w4mHl5cSlLSenm50CWg=";
+    rev = "71899313d36ce14de6646ef760fa6bbc5c0cc067";
+    hash = "sha256-bA+4wGAygdbHcOMGFwNyzn2daQ8E7NeOTUF2Tr3RQww=";
   };
 
   nativeBuildInputs = [ wrapQtAppsHook cmake ninja pkg-config python.pkgs.pythonImportsCheckHook ];
