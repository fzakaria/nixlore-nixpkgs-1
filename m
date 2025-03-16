From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixVersions.nix_2_26: Typo
Date: Sun, 16 Mar 2025 20:12:47 +0000
Message-ID: <390479.patch.72f7256ad5b5@nixpkgs.nixlore.dev>
In-Reply-To: <390479@nixpkgs.nixlore.dev>
References: <390479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390479/commits/72f7256ad5b5093cd76f0a03097fdd7975b55895
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nix/pull/12600
(cherry picked from commit 8f38b56e2000e18717fb69101c2c9c3c61fea0ec)
---
 .../package-management/nix/vendor/2_26/packaging/components.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
index 38af5a5c6a1d..98a2f1026bea 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
@@ -51,7 +51,7 @@ let
 
   setVersionLayer = finalAttrs: prevAttrs: {
     preConfigure =
-      prevAttrs.prevAttrs or ""
+      prevAttrs.preConfigure or ""
       +
         # Update the repo-global .version file.
         # Symlink ./.version points there, but by default only workDir is writable.
