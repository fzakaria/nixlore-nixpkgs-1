From: "nsidiropoulos" <nikolaos@sidiropoulos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] CI fix
Date: Tue, 14 Nov 2023 12:40:26 +0000
Message-ID: <267441.patch.2bf62034791c@nixpkgs.nixlore.dev>
In-Reply-To: <267441@nixpkgs.nixlore.dev>
References: <267441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267441/commits/2bf62034791cfead5ba2806b6f0c6d0d1d4225c4
X-GitHub-Login: nsidiropoulos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 12 ++++++------
 pkgs/by-name/cp/cppdap/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3f7e4190a962..fc9553accea8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13126,18 +13126,18 @@
     githubId = 20391;
     name = "Nahum Shalman";
   };
-  nsnelson = {
-    email = "noah.snelson@protonmail.com";
-    github = "peeley";
-    githubId = 30942198;
-    name = "Noah Snelson";
-  };
   nsidiropoulos = {
     email = "nikolaos@sidiropoulos.dev";
     github = "nsidiropoulos";
     githubId = 144605927;
     name = "Nikolaos Sidiropoulos";
   };
+  nsnelson = {
+    email = "noah.snelson@protonmail.com";
+    github = "peeley";
+    githubId = 30942198;
+    name = "Noah Snelson";
+  };
   nthorne = {
     email = "notrupertthorne@gmail.com";
     github = "nthorne";
diff --git a/pkgs/by-name/cp/cppdap/package.nix b/pkgs/by-name/cp/cppdap/package.nix
index 014dd7b180f9..761f0dc1ab85 100644
--- a/pkgs/by-name/cp/cppdap/package.nix
+++ b/pkgs/by-name/cp/cppdap/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     install -Dm755 "$TMP/source/build/hello_debugger" "$out/bin/examples/hello_debugger"
     install -Dm755 "$TMP/source/build/simple_net_client_server" "$out/bin/examples/simple_net_client_server"
   '';
-  
+
   meta = {
     homepage = "https://github.com/google/cppdap";
     description = "C++ library for the Debug Adapter Protocol";
@@ -53,4 +53,4 @@ stdenv.mkDerivation rec {
     platforms = lib.flatten (with lib.platforms; [ linux darwin freebsd netbsd openbsd windows cygwin ]);
     maintainers = with lib.maintainers; [ nsidiropoulos ];
   };
-}
\ No newline at end of file
+}
