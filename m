From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] julia_113-bin: 1.13.4 -> 1.13.5
Date: Fri, 11 Dec 2026 12:21:07 +0000
Message-ID: <600766.patch.1f12654f1ef3@nixpkgs.nixlore.dev>
In-Reply-To: <600766@nixpkgs.nixlore.dev>
References: <600766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600766/commits/1f12654f1ef32d94c406c89f1db8a5ef8079a5af
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 50aa8333538a..a4bdc981171a 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -66,11 +66,11 @@ in
   );
   julia_113-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
-      version = "1.13.4";
+      version = "1.13.5";
       sha256 = {
-        x86_64-linux = "0c21xka08bakf4nhcjagsahlh3js2bbn856laz6wryli7gqmh5ng";
-        aarch64-linux = "1rad4x05xmb6v39fxxail2mxviby4snf9w2zr78fr8a93sslr0fi";
-        aarch64-darwin = "1zm8p63k5s85rh4rcd30hm53cjs89vxfx1x9cakvkbfb7scs2n4f";
+        x86_64-linux = "1lfaibndc8gcl34xijga4ii131qgk2vfx0fi27vjqk8pwh8bahry";
+        aarch64-linux = "07d255ligi840isxv0gvs04mskxhwadcli3lw9pxjakqck9kp9pb";
+        aarch64-darwin = "13xrzkviqlz5p6nvi3zsjcr18z0vj2r6875c0mwmb4w46csczj2f";
       };
     }) { }
   );
