From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clj-kondo: 2026.12.01 -> 2026.12.07
Date: Sat, 12 Dec 2026 12:36:58 +0000
Message-ID: <601318.patch.1474867e7e8d@nixpkgs.nixlore.dev>
In-Reply-To: <601318@nixpkgs.nixlore.dev>
References: <601318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601318/commits/1474867e7e8d3463f9aec6f650aed0993073333f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clj-kondo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clj-kondo/package.nix b/pkgs/by-name/cl/clj-kondo/package.nix
index 021b4ec814b7..069cac7c14a5 100644
--- a/pkgs/by-name/cl/clj-kondo/package.nix
+++ b/pkgs/by-name/cl/clj-kondo/package.nix
@@ -7,11 +7,11 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "clj-kondo";
-  version = "2026.12.01";
+  version = "2026.12.07";
 
   src = fetchurl {
     url = "https://github.com/clj-kondo/clj-kondo/releases/download/v${finalAttrs.version}/clj-kondo-${finalAttrs.version}-standalone.jar";
-    sha256 = "sha256-lR9WYRsYU2Hsm03Mi8GTiPYiBbsBLe7eFz2cXQipylo=";
+    sha256 = "sha256-brlwLfpQfBtvaoUqAdb68gI8/mtp3DaB+AG5QEA8gQo=";
   };
 
   extraNativeImageBuildArgs = [
