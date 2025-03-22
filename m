From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] gle: add homepage
Date: Sat, 22 Mar 2025 13:09:01 +0000
Message-ID: <392090.patch.413ddcc18ed5@nixpkgs.nixlore.dev>
In-Reply-To: <392090@nixpkgs.nixlore.dev>
References: <392090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392090/commits/413ddcc18ed55c1d2b3d8d081ef7d962888eb910
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gle/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gl/gle/package.nix b/pkgs/by-name/gl/gle/package.nix
index b1b064fdb17c..b2aa72fb03ac 100644
--- a/pkgs/by-name/gl/gle/package.nix
+++ b/pkgs/by-name/gl/gle/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Tubing and extrusion library";
+    homepage = "https://www.linas.org/gle/";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.linux;
