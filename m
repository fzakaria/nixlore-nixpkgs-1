From: "jim3692" <31220180+jim3692@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-{beta,devedition}-unwrapped: 119.0b9 -> 120.0b4
Date: Tue, 31 Oct 2023 09:10:47 +0000
Message-ID: <264553.patch.7ca5ea8022af@nixpkgs.nixlore.dev>
In-Reply-To: <264553@nixpkgs.nixlore.dev>
References: <264553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264553/commits/7ca5ea8022afd2dee422a94cf3012176e7e0983e
X-GitHub-Login: jim3692
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/firefox/packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index e58ee63d08c6..f5a914a8469b 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -30,11 +30,11 @@
 
   firefox-beta = buildMozillaMach rec {
     pname = "firefox-beta";
-    version = "119.0b9";
+    version = "120.0b4";
     applicationName = "Mozilla Firefox Beta";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "11d07474e3ca72a4e2f60053882e09a215e0d29d6830d0cd41447bb67370118356090af7adcbacd7703ad9fcdda83c9f909419c86b8f3bf2eacd9ca3d3aa3f54";
+      sha512 = "e131977aa529d7efac2ff0999a00f169eeb85c2ace8aeb08a16df1da590afa740cca68a7993d94ad3855d72d4c4b9d8b40301f0d177dfd700055396ab1d3aa66";
     };
 
     meta = {
@@ -58,12 +58,12 @@
 
   firefox-devedition = (buildMozillaMach rec {
     pname = "firefox-devedition";
-    version = "119.0b9";
+    version = "120.0b4";
     applicationName = "Mozilla Firefox Developer Edition";
     branding = "browser/branding/aurora";
     src = fetchurl {
       url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "ce3e2adb3171aa05c7af3b7a4ea25eaafbc109c522b90e26aad577192a0902000fb7d705fa5707a9a7d0be2ab1c0cddc5a98abbe6549e1377c0a1d765bda62eb";
+      sha512 = "f063b826ded391fb58a64337560b3bf1551a7af21a4552baab2fabd969c77bf4e5c8719ae539488c8ab7e7081c150d51d15278988801608a94314b20ef387c93";
     };
 
     meta = {
