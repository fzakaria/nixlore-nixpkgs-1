From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc1541: 4.1 -> unstable-2024-02-29
Date: Sat, 14 Dec 2024 14:14:13 +0000
Message-ID: <365193.patch.0a31a79c31c6@nixpkgs.nixlore.dev>
In-Reply-To: <365193@nixpkgs.nixlore.dev>
References: <365193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365193/commits/0a31a79c31c6e26e2b1e69dc9500beafa0add0c2
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc1541/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
index e6bc0e56a7d3..80f85809e05a 100644
--- a/pkgs/by-name/cc/cc1541/package.nix
+++ b/pkgs/by-name/cc/cc1541/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cc1541";
-  version = "4.1";
+  version = "unstable-2024-02-29";
 
   src = fetchFromBitbucket {
     owner = "ptv_claus";
     repo = "cc1541";
-    rev = finalAttrs.version;
-    hash = "sha256-b8cEGC3WxrjebQjed/VD9SIWkiQpNaE2yW+bQRCtmSs=";
+    rev = "f51ba77";
+    hash = "sha256-IKkQhm6oBpv6VZNLxt1SMVZ6Xm8AGNjxLfHYS2OvT8A=";
   };
 
   env.ENABLE_MAN = 1;
