From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tensorflow-probability: 0.24.0 -> 0.25.0
Date: Sun, 10 Nov 2024 15:30:54 +0000
Message-ID: <355007.patch.08e65e669ae3@nixpkgs.nixlore.dev>
In-Reply-To: <355007@nixpkgs.nixlore.dev>
References: <355007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355007/commits/08e65e669ae380e7a25846e2f2a7125581926f5c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/tensorflow/probability/compare/v0.24.0...v0.25.0

Changelog:
https://github.com/tensorflow/probability/releases/tag/v0.25.0
---
 .../python-modules/tensorflow-probability/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
index 7b059969ebb6..862520463b30 100644
--- a/pkgs/development/python-modules/tensorflow-probability/default.nix
+++ b/pkgs/development/python-modules/tensorflow-probability/default.nix
@@ -39,7 +39,7 @@
 }:
 
 let
-  version = "0.24.0";
+  version = "0.25.0";
   pname = "tensorflow-probability";
 
   # first build all binaries and generate setup.py using bazel
@@ -49,7 +49,7 @@ let
       owner = "tensorflow";
       repo = "probability";
       rev = "refs/tags/v${version}";
-      hash = "sha256-V6aw4NtGOHlvcbgLWMH29x81eck1PyzV93ANelvpL4c=";
+      hash = "sha256-LXQfGFgnM7WYUQjJ2Y3jskdeJ/dEKz+Afg+UOQjv5kc=";
     };
     nativeBuildInputs = [
       absl-py
