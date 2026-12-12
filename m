From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpraWithNvenc: 7.0 -> 7.0.2
Date: Sat, 12 Dec 2026 03:21:48 +0000
Message-ID: <601148.patch.66420ebb07b8@nixpkgs.nixlore.dev>
In-Reply-To: <601148@nixpkgs.nixlore.dev>
References: <601148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601148/commits/66420ebb07b83d5dd7368dd1bdc7f0fff19473b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index abc74d3cb0b6..3d7664d6fd46 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -105,14 +105,14 @@ let
 in
 effectiveBuildPythonApplication (finalAttrs: {
   pname = "xpra";
-  version = "7.0";
+  version = "7.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
     repo = "xpra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PAA5UqBW2opLULkF5K5z9k7of1QF3iDUsQfzB+iEMzw=";
+    hash = "sha256-aftL/dBJr92nW8NG3gjGYFxCIZ6PQ4KwhHeD8k7dk7M=";
   };
 
   patches = [
