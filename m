From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.manim-slides: add missing build dependency
Date: Sun, 18 Aug 2024 00:32:06 +0000
Message-ID: <335490.patch.8b47eab338d9@nixpkgs.nixlore.dev>
In-Reply-To: <335490@nixpkgs.nixlore.dev>
References: <335490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335490/commits/8b47eab338d90b334ed41373ca423e066651d5e8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manim-slides/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
index 7d9292b54224..0ef0941b2ba3 100644
--- a/pkgs/development/python-modules/manim-slides/default.nix
+++ b/pkgs/development/python-modules/manim-slides/default.nix
@@ -5,6 +5,7 @@
   pythonOlder,
 
   hatchling,
+  hatch-fancy-pypi-readme,
   manim,
   ffmpeg,
 
@@ -48,6 +49,7 @@ buildPythonPackage rec {
 
   build-system = [
     hatchling
+    hatch-fancy-pypi-readme
   ];
 
   pythonRemoveDeps = [ "opencv-python" ];
