From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deja-dup: 47.0 -> 48.0
Date: Mon, 24 Mar 2025 01:42:54 +0000
Message-ID: <392579.patch.b18f1eb06072@nixpkgs.nixlore.dev>
In-Reply-To: <392579@nixpkgs.nixlore.dev>
References: <392579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392579/commits/b18f1eb06072d3c6b2fdaa6aee039e62f5faedff
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deja-dup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deja-dup/package.nix b/pkgs/by-name/de/deja-dup/package.nix
index 0c7d6883db31..5c70d1a1fb9b 100644
--- a/pkgs/by-name/de/deja-dup/package.nix
+++ b/pkgs/by-name/de/deja-dup/package.nix
@@ -27,14 +27,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "deja-dup";
-  version = "47.0";
+  version = "48.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "deja-dup";
     rev = finalAttrs.version;
-    hash = "sha256-MjZ+NkNAzwEnC9R48Q5Cb3+c5jM7ooOv7+5TQ6Xo4LM=";
+    hash = "sha256-VuVBgMRGiJ2EAhwyB6PDQCPCmatTZLYPshXDawLalDg=";
   };
 
   patches = [
