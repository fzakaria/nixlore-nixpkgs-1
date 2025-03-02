From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goku: add `meta.changelog`
Date: Sun, 02 Mar 2025 16:23:38 +0000
Message-ID: <386415.patch.6f964d3d2d3f@nixpkgs.nixlore.dev>
In-Reply-To: <386415@nixpkgs.nixlore.dev>
References: <386415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386415/commits/6f964d3d2d3fca7fed797a9e5a5b2dca44c3502e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e782690289ef847b7ed2c05210af4409f21c24e)
---
 pkgs/by-name/go/goku/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/goku/package.nix b/pkgs/by-name/go/goku/package.nix
index 2411355a6359..b9105bf01248 100644
--- a/pkgs/by-name/go/goku/package.nix
+++ b/pkgs/by-name/go/goku/package.nix
@@ -40,6 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    changelog = "https://github.com/yqrashawn/GokuRakuJoudo/blob/v${finalAttrs.version}/CHANGELOG.org";
     description = "Karabiner configurator";
     homepage = "https://github.com/yqrashawn/GokuRakuJoudo";
     license = lib.licenses.gpl3;
