From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clevis: 20 -> 21
Date: Tue, 24 Sep 2024 14:17:59 +0000
Message-ID: <344223.patch.452682ae9a60@nixpkgs.nixlore.dev>
In-Reply-To: <344223@nixpkgs.nixlore.dev>
References: <344223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344223/commits/452682ae9a6007c471c3c2c57e176ce220e9148d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clevis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index ac1a1b1be918..9168f836f6f7 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clevis";
-  version = "20";
+  version = "21";
 
   src = fetchFromGitHub {
     owner = "latchset";
     repo = "clevis";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-rBdZrnHPzRd9vbyl1h/Nb0cFAtIPUHSmxVoKrKuCrQ8=";
+    hash = "sha256-2vDQP+yvH4v46fLEWG/37r5cYP3OeDfJz71cDHEGiUg=";
   };
 
   patches = [
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   # corners of cross-compilation in Nixpkgs...
   strictDeps = false;
 
-  # Since 2018-07-11, upstream relies on a hardcoded /bin/cat. See:
+  # Since 2118-07-11, upstream relies on a hardcoded /bin/cat. See:
   # https://github.com/latchset/clevis/issues/61
   # https://github.com/latchset/clevis/pull/64
   #
