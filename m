From: "bharadwaj6" <1695154+bharadwaj6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv.darwin: bootstrap darwin using updated tools
Date: Sat, 15 Jun 2024 16:56:32 +0000
Message-ID: <320093.patch.8f75110630f9@nixpkgs.nixlore.dev>
In-Reply-To: <320093@nixpkgs.nixlore.dev>
References: <320093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320093/commits/8f75110630f9c049aac85bfd16359944d0c57794
X-GitHub-Login: bharadwaj6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bootstrap-files/aarch64-apple-darwin.nix   | 18 +++++++++---------
 .../bootstrap-files/x86_64-apple-darwin.nix    | 18 +++++++++---------
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/stdenv/darwin/bootstrap-files/aarch64-apple-darwin.nix b/pkgs/stdenv/darwin/bootstrap-files/aarch64-apple-darwin.nix
index c3f2d8839547..d06a59a4366a 100644
--- a/pkgs/stdenv/darwin/bootstrap-files/aarch64-apple-darwin.nix
+++ b/pkgs/stdenv/darwin/bootstrap-files/aarch64-apple-darwin.nix
@@ -2,20 +2,20 @@
 # $ ./refresh-tarballs.bash --targets=aarch64-apple-darwin
 #
 # Metadata:
-# - nixpkgs revision: d03a4482228d4d6dbd2d4b425b6dfcd49ebe765f
+# - nixpkgs revision: a9858885e197f984d92d7fe64e9fff6b2e488d40
 # - hydra build: https://hydra.nixos.org/job/nixpkgs/trunk/stdenvBootstrapTools.aarch64-apple-darwin.build/latest
-# - resolved hydra build: https://hydra.nixos.org/build/255282138
-# - instantiated derivation: /nix/store/cahnprnkg9z2aij3hj4rkbkc4l8190mf-stdenv-bootstrap-tools.drv
-# - output directory: /nix/store/zxxcz7sza5ypy061rsg7cmr7h0a96hbb-stdenv-bootstrap-tools
-# - build time: Wed, 03 Apr 2024 07:59:44 +0000
+# - resolved hydra build: https://hydra.nixos.org/build/262889653
+# - instantiated derivation: /nix/store/j0jxbqlxribp7qdwxqfx00r899w14fmc-stdenv-bootstrap-tools.drv
+# - output directory: /nix/store/j762s436dlmp86h6chqaq8p6fczxfg8y-stdenv-bootstrap-tools
+# - build time: Wed, 12 Jun 2024 21:44:55 +0000
 {
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/aarch64-apple-darwin/d03a4482228d4d6dbd2d4b425b6dfcd49ebe765f/bootstrap-tools.tar.xz";
-    hash = "sha256-a37OgMdTHjFyKs4UTxoD7zx6Te3A7zsSjhbFHzbNxQ8=";
+    url = "http://tarballs.nixos.org/stdenv/aarch64-apple-darwin/a9858885e197f984d92d7fe64e9fff6b2e488d40/bootstrap-tools.tar.xz";
+    hash = "sha256-07G5f1IWW38IS/ALPaNVG3JSGZNq5m8CH2Jti7Ukvlw=";
   };
   unpack = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/aarch64-apple-darwin/d03a4482228d4d6dbd2d4b425b6dfcd49ebe765f/unpack.nar.xz";
-    hash = "sha256-XCVy6TMDJ1DKFnhIT1NHzdQUjY/TPKLV67Zi/ANIpms=";
+    url = "http://tarballs.nixos.org/stdenv/aarch64-apple-darwin/a9858885e197f984d92d7fe64e9fff6b2e488d40/unpack.nar.xz";
+    hash = "sha256-d7hHlsqMBCp4cQ+OOC6d6bBdGfCtjE4Y5zE0DPCnvfY=";
     name = "unpack";
     unpack = true;
   };
diff --git a/pkgs/stdenv/darwin/bootstrap-files/x86_64-apple-darwin.nix b/pkgs/stdenv/darwin/bootstrap-files/x86_64-apple-darwin.nix
index bbef3ec3345b..462c34d00cf7 100644
--- a/pkgs/stdenv/darwin/bootstrap-files/x86_64-apple-darwin.nix
+++ b/pkgs/stdenv/darwin/bootstrap-files/x86_64-apple-darwin.nix
@@ -2,20 +2,20 @@
 # $ ./refresh-tarballs.bash --targets=x86_64-apple-darwin
 #
 # Metadata:
-# - nixpkgs revision: d03a4482228d4d6dbd2d4b425b6dfcd49ebe765f
+# - nixpkgs revision: a9858885e197f984d92d7fe64e9fff6b2e488d40
 # - hydra build: https://hydra.nixos.org/job/nixpkgs/trunk/stdenvBootstrapTools.x86_64-apple-darwin.build/latest
-# - resolved hydra build: https://hydra.nixos.org/build/255281731
-# - instantiated derivation: /nix/store/44wnr0ikrbcxkakfqhhm2cz6gsh6wjni-stdenv-bootstrap-tools.drv
-# - output directory: /nix/store/lsl9rl3zj9nr318w471vvmlvxzj21b2k-stdenv-bootstrap-tools
-# - build time: Wed, 03 Apr 2024 07:56:15 +0000
+# - resolved hydra build: https://hydra.nixos.org/build/262915746
+# - instantiated derivation: /nix/store/95dx9bah8maicm6n3835419k56j3f65q-stdenv-bootstrap-tools.drv
+# - output directory: /nix/store/n5sgnyfmdy084lgl8g8nqkfnpva01pky-stdenv-bootstrap-tools
+# - build time: Wed, 12 Jun 2024 21:48:39 +0000
 {
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/x86_64-apple-darwin/d03a4482228d4d6dbd2d4b425b6dfcd49ebe765f/bootstrap-tools.tar.xz";
-    hash = "sha256-3OBigzlbu/Z6g8r7hsOWg95HTv7IJw9Nvbamwvw+88w=";
+    url = "http://tarballs.nixos.org/stdenv/x86_64-apple-darwin/a9858885e197f984d92d7fe64e9fff6b2e488d40/bootstrap-tools.tar.xz";
+    hash = "sha256-RMY1F58gtVqpfndTGoMmW3IGvcMX0HKzqvxDYV9RctA=";
   };
   unpack = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/x86_64-apple-darwin/d03a4482228d4d6dbd2d4b425b6dfcd49ebe765f/unpack.nar.xz";
-    hash = "sha256-93GK8LjjgUBknxsylfGVr0DG4AbWVIQEIWrwxhDW07k=";
+    url = "http://tarballs.nixos.org/stdenv/x86_64-apple-darwin/a9858885e197f984d92d7fe64e9fff6b2e488d40/unpack.nar.xz";
+    hash = "sha256-atIi3sHIM0fEW3ozFrIzLB4VyPoEMS2w/A9psdM6x1k=";
     name = "unpack";
     unpack = true;
   };
