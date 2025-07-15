From: "pxlman" <agxgv7573@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] xfox: linting the package.nix
Date: Tue, 15 Jul 2025 18:28:13 +0000
Message-ID: <425528.patch.0feb46b22325@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/0feb46b223258c6d2d58b982bc0eec3564a03362
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
index 10a5e27a7eef..fff616156a06 100644
--- a/pkgs/by-name/xf/xfox/package.nix
+++ b/pkgs/by-name/xf/xfox/package.nix
@@ -20,8 +20,8 @@ python3Packages.buildPythonApplication rec {
   ];
   postPatch = ''
     substituteInPlace setup.py --replace "evdev-binary" "evdev"
-      '';
-    meta = {
+  '';
+  meta = {
     description = "Tool to remap gamepads to act as a virtual xbox gamepad.";
     homepage = "https://github.com/pxlman/xfox";
     license = lib.licenses.mit;
