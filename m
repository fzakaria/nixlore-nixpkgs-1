From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] glfw3: enable strictDeps and __structuredAttrs
Date: Sat, 23 Nov 2024 18:00:43 +0000
Message-ID: <358521.patch.53b313a98f4c@nixpkgs.nixlore.dev>
In-Reply-To: <358521@nixpkgs.nixlore.dev>
References: <358521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358521/commits/53b313a98f4c21f18028c0b222d55847d0ef2d5e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 1c6ac264654e6d821097e54ad005877a27cc3097)
---
 pkgs/by-name/gl/glfw3/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index 82f88e0328e6..df7bcdbdaaa5 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -87,6 +87,9 @@ stdenv.mkDerivation {
     ];
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = with lib; {
     description = "Multi-platform library for creating OpenGL contexts and managing input, including keyboard, mouse, joystick and time";
     homepage = "https://www.glfw.org/";
