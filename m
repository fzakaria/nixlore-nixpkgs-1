From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gdbm: nixfmt-rfc-style
Date: Wed, 03 Jul 2024 23:18:57 +0000
Message-ID: <324436.patch.bdbc71bf3907@nixpkgs.nixlore.dev>
In-Reply-To: <324436@nixpkgs.nixlore.dev>
References: <324436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324436/commits/bdbc71bf3907be2c2a70d53db974a7e562a60b82
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbm/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gd/gdbm/package.nix b/pkgs/by-name/gd/gdbm/package.nix
index fab0c3f9d128..ad17365e7d95 100644
--- a/pkgs/by-name/gd/gdbm/package.nix
+++ b/pkgs/by-name/gd/gdbm/package.nix
@@ -15,15 +15,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dLEIHSH/8TrkvXwW5dblBKTCb3zeHcoNljpIQXS7ys0=";
   };
 
-  nativeBuildInputs = [
-    updateAutotoolsGnuConfigScriptsHook
-  ];
+  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
-  configureFlags = [
-    (lib.enableFeature true "libgdbm-compat")
-  ];
+  configureFlags = [ (lib.enableFeature true "libgdbm-compat") ];
 
-  outputs = [ "out" "dev" "info" "lib" "man" ];
+  outputs = [
+    "out"
+    "dev"
+    "info"
+    "lib"
+    "man"
+  ];
 
   doCheck = true;
 
