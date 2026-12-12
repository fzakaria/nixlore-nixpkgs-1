From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shimmy: 2.0.1 -> 2.1.0
Date: Sat, 12 Dec 2026 00:34:55 +0000
Message-ID: <601102.patch.29b93908ca27@nixpkgs.nixlore.dev>
In-Reply-To: <601102@nixpkgs.nixlore.dev>
References: <601102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601102/commits/29b93908ca2728adc21abddfb3b3540958f6ee94
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Shimmy/compare/v2.0.1...v2.1.0

Changelog: https://github.com/Farama-Foundation/Shimmy/releases/tag/v2.1.0
---
 pkgs/development/python-modules/shimmy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shimmy/default.nix b/pkgs/development/python-modules/shimmy/default.nix
index d807cb51fb98..9889363ae026 100644
--- a/pkgs/development/python-modules/shimmy/default.nix
+++ b/pkgs/development/python-modules/shimmy/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shimmy";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "Shimmy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vMVvD/UNzGs6igYskQ/L+yt0v5kdjOVal0sfaTkirsU=";
+    hash = "sha256-wpsF9hBFW3Vk4moVvpg8IRo1AV8OWOF3osxRymPHJUM=";
   };
 
   build-system = [
