From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] glfw3: enable strictDeps and __structuredAttrs
Date: Thu, 21 Nov 2024 22:16:40 +0000
Message-ID: <358007.patch.1c6ac264654e@nixpkgs.nixlore.dev>
In-Reply-To: <358007@nixpkgs.nixlore.dev>
References: <358007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358007/commits/1c6ac264654e6d821097e54ad005877a27cc3097
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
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
