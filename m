From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kamailio: 5.7.4 -> 6.0.1
Date: Wed, 12 Mar 2025 18:31:35 +0000
Message-ID: <389309.patch.903c60286e8d@nixpkgs.nixlore.dev>
In-Reply-To: <389309@nixpkgs.nixlore.dev>
References: <389309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389309/commits/903c60286e8d68da1f7ad24b20a9d2be55ed8570
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kamailio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kamailio/package.nix b/pkgs/by-name/ka/kamailio/package.nix
index c83d81c31ed9..df8d16cbebbf 100644
--- a/pkgs/by-name/ka/kamailio/package.nix
+++ b/pkgs/by-name/ka/kamailio/package.nix
@@ -11,7 +11,7 @@
   libevent,
   libxml2,
   mariadb-connector-c,
-  pcre,
+  pcre2,
   gnugrep,
   gawk,
   coreutils,
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kamailio";
-  version = "5.7.4";
+  version = "6.0.1";
 
   src = fetchurl {
     url = "https://www.kamailio.org/pub/kamailio/${finalAttrs.version}/src/kamailio-${finalAttrs.version}_src.tar.gz";
-    hash = "sha256-AP9zgGFuoM+gsVmoepfedFTwDOM3RpsRpO6gS/4AMfM=";
+    hash = "sha256-jB1htMFHBtwnSNN7GtQFU5cnYgWpTgvXDjn9mMR1PQE=";
   };
 
   buildInputs = [
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libevent
     libxml2
     mariadb-connector-c
-    pcre
+    pcre2
     openssl
   ];
 
