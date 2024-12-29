From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tmp
Date: Sun, 29 Dec 2024 10:25:47 +0000
Message-ID: <369062.patch.6902c39b1031@nixpkgs.nixlore.dev>
In-Reply-To: <369062@nixpkgs.nixlore.dev>
References: <369062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369062/commits/6902c39b103112fd36a84aeab26fb4b5714535f7
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dekko/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dekko/package.nix b/pkgs/by-name/de/dekko/package.nix
index 7bb9198de078..f9c4162b0efa 100644
--- a/pkgs/by-name/de/dekko/package.nix
+++ b/pkgs/by-name/de/dekko/package.nix
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
   */
 
   meta = {
-    description = "Document Viewer application for Ubuntu Touch devices";
+    description = "Convergent E-Mail client for Ubuntu Touch devices";
     homepage = "https://gitlab.com/dekkan/dekko";
     changelog = "https://gitlab.com/dekkan/dekko/-/releases/${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
