From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verapdf: add meta.platforms
Date: Wed, 12 Mar 2025 15:21:04 +0000
Message-ID: <389261.patch.aff3effd6656@nixpkgs.nixlore.dev>
In-Reply-To: <389261@nixpkgs.nixlore.dev>
References: <389261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389261/commits/aff3effd665604e625f059a2ffb0575efcb73f2e
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verapdf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
index 77e3185e5818..1b0d0503ef6f 100644
--- a/pkgs/by-name/ve/verapdf/package.nix
+++ b/pkgs/by-name/ve/verapdf/package.nix
@@ -71,6 +71,7 @@ maven.buildMavenPackage rec {
       # or
       lib.licenses.mpl20
     ];
+    platforms = lib.platforms.unix;
     mainProgram = "verapdf-gui";
     maintainers = [
       lib.maintainers.mohe2015
