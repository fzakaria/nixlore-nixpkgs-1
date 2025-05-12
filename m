From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mcpelauncher-ui-qt: 1.1.2-qt6 -> 1.2.0-qt6
Date: Mon, 12 May 2025 22:00:24 +0000
Message-ID: <406591.patch.3f85194c2a11@nixpkgs.nixlore.dev>
In-Reply-To: <406591@nixpkgs.nixlore.dev>
References: <406591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406591/commits/3f85194c2a11c1eb0f8fe325348027cd84b84576
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/minecraft-linux/mcpelauncher-ui-manifest/compare/v1.1.2-qt6...v1.2.0-qt6
Changelog:
https://github.com/minecraft-linux/mcpelauncher-ui-manifest/releases/tag/v1.2.0-qt6
(cherry picked from commit 69f2c322627098189d1492063c0afcee0f442f47)
---
 pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
index 6867af4464ee..81352635f66d 100644
--- a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "mcpelauncher-ui-manifest";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-R9wE1lS7x1IIPgVahXjF5Yg2ca+GsiQuF41pWf2edXY=";
+    hash = "sha256-333PwfBWhdfJSi1XrJNHidMYZrzSReb8s4VxBASFQ6Q=";
   };
 
   patches = [
