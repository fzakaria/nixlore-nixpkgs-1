From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-changelog: 2.4.0 -> 2.5.0
Date: Thu, 12 Sep 2024 06:47:35 +0000
Message-ID: <341312.patch.b7fbcf971af6@nixpkgs.nixlore.dev>
In-Reply-To: <341312@nixpkgs.nixlore.dev>
References: <341312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341312/commits/b7fbcf971af696d75de854da8ce435ddf8750a79
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/cookpete/auto-changelog/compare/v2.4.0...v2.5.0
changelog: https://github.com/cookpete/auto-changelog/blob/master/CHANGELOG.md#v250
---
 pkgs/by-name/au/auto-changelog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/auto-changelog/package.nix b/pkgs/by-name/au/auto-changelog/package.nix
index ba35a26d6e37..0add7c39c6c9 100644
--- a/pkgs/by-name/au/auto-changelog/package.nix
+++ b/pkgs/by-name/au/auto-changelog/package.nix
@@ -10,18 +10,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "auto-changelog";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "cookpete";
     repo = "auto-changelog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qgJ/TVyViMhISt/EfCWV7XWQLXKTeZalGHFG905Ma5I=";
+    hash = "sha256-ticQpDOQieLaWXfavDKIH0jSenRimp5QYeJy42BjpKw=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-rP/Xt0txwfEUmGZ0CyHXSEG9zSMtv8wr5M2Na+6PbyQ=";
+    hash = "sha256-NGQbzogQi0XbeGd7fYNyw0i9Yo9j91CfeTdO7nhq4Yw=";
   };
 
   nativeBuildInputs = [
