From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headphones-toolbox: 0.0.4 -> 0.0.5
Date: Thu, 16 May 2024 15:47:07 +0000
Message-ID: <261845.c2115597334@nixpkgs.nixlore.dev>
In-Reply-To: <261845@nixpkgs.nixlore.dev>
References: <261845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261845#issuecomment-2115597334
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package
.nix
index 9f520d7c4875..56d6ca9c9401 100644
--- a/pkgs/by-name/he/headphones-toolbox/package.nix
+++ b/pkgs/by-name/he/headphones-toolbox/package.nix
@@ -8,11 +8,11 @@

 stdenv.mkDerivation (finalAttrs: {
   name = "headphones-toolbox";
-  version = "0.0.5";
+  version = "0.0.6";

   src = fetchurl {
-    url = "https://github.com/ploopyco/headphones-toolbox/releases/download/app-v${finalAttrs.version}/ploopy-headphones-toolbox_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-lWjmpybGcL3sbBng8zCTUtwYhlrQ6cCrKkhiu+g9MsE=";
+    url = "https://github.com/george-norton/headphones-toolbox/releases/download/v${finalAttrs.version}/ploopy-headphones-toolbox_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-iE3K2lmVuTbsOhE9b3WKFRErE4SFxa73YbxcElTUc0s=";
   };

   nativeBuildInputs = [
```
