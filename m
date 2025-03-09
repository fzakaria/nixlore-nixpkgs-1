From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcsync: 0.3.1 -> 0.3.2
Date: Sun, 09 Mar 2025 12:40:03 +0000
Message-ID: <388424.patch.2300cc6ca99b@nixpkgs.nixlore.dev>
In-Reply-To: <388424@nixpkgs.nixlore.dev>
References: <388424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388424/commits/2300cc6ca99bc62bed9b29adea6464c59ecb4ea0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcsync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lc/lcsync/package.nix b/pkgs/by-name/lc/lcsync/package.nix
index dc468fb4e397..cc4746c77ddc 100644
--- a/pkgs/by-name/lc/lcsync/package.nix
+++ b/pkgs/by-name/lc/lcsync/package.nix
@@ -8,14 +8,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "lcsync";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "librecast";
     repo = "lcsync";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x8KjvUtn00g+zxDfSWZq4WgALDKRgbCF9rtipdOMbpc=";
+    hash = "sha256-KirMifJ5Mc3WXuIZjFv6ZIzpz/bjGHMU2jnRGGQ2w/I=";
   };
   buildInputs = [
     lcrq
