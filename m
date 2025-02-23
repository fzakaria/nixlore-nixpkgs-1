From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goku: add `meta.changelog`
Date: Sun, 23 Feb 2025 18:45:12 +0000
Message-ID: <384578.patch.5e782690289e@nixpkgs.nixlore.dev>
In-Reply-To: <384578@nixpkgs.nixlore.dev>
References: <384578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384578/commits/5e782690289ef847b7ed2c05210af4409f21c24e
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
