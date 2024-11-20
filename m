From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] u-config-unwrapped: 0.33.1 -> 0.33.3
Date: Wed, 20 Nov 2024 20:12:04 +0000
Message-ID: <357648.patch.923b2b9dd511@nixpkgs.nixlore.dev>
In-Reply-To: <357648@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648/commits/923b2b9dd51124341ec60c26aaa57f25a0a0434b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
index bc35a80319f4..f66b719bf769 100644
--- a/pkgs/by-name/u-/u-config-unwrapped/package.nix
+++ b/pkgs/by-name/u-/u-config-unwrapped/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "u-config";
-  version = "0.33.1";
+  version = "0.33.3";
 
   src = fetchFromGitHub {
     owner = "skeeto";
     repo = "u-config";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r1zcXKLqw/gK+9k3SX7OCBaZhvV2ya5VC9O3h+WdkyY=";
+    hash = "sha256-2chZwS8aC7mbPJwsf5tju2ZNZNda650qT+ARjNJ2k2g=";
   };
 
   nativeBuildInputs = [
