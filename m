From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free42: 3.5.4 -> 3.5.5
Date: Sat, 12 Dec 2026 11:50:13 +0000
Message-ID: <601283.patch.67e189defce8@nixpkgs.nixlore.dev>
In-Reply-To: <601283@nixpkgs.nixlore.dev>
References: <601283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601283/commits/67e189defce8351d0811db672da856402f2c4bbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index b3683170a972..2595421b132b 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "free42";
-  version = "3.5.4";
+  version = "3.5.5";
 
   src = fetchurl {
     url = "https://thomasokken.com/free42/upstream/free42-nologo-${finalAttrs.version}.tgz";
-    hash = "sha256-crHhjsndjjQTv7p+SaLD5GqnQU8xcJT4dbR655beCQs=";
+    hash = "sha256-C4xIDqw425lu239ZdQxyy1PgUr6S87XZpJtagzeVHcQ=";
   };
 
   nativeBuildInputs = [
