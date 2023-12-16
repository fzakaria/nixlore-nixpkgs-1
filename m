From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-browser: 23.9.1.962-1 -> 23.9.1.1077-1
Date: Sat, 16 Dec 2023 18:16:28 +0000
Message-ID: <274776.patch.b3400585f55c@nixpkgs.nixlore.dev>
In-Reply-To: <274776@nixpkgs.nixlore.dev>
References: <274776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274776/commits/b3400585f55cbae2583610568a56051a2bdd5291
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/yandex-browser/default.nix           | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 24148153cf89..c0ed5c0ff2ff 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -54,15 +54,15 @@
 
 let
   version = {
-    corporate = "23.9.1.1016-1";
-    beta = "23.9.1.1028-1";
-    stable = "23.9.1.962-1";
+    corporate = "23.11.1.785-1";
+    beta = "23.11.1.675-1";
+    stable = "23.9.1.1077-1";
   }.${edition};
 
   hash = {
-    corporate = "sha256-A/MjphA6vefDzPmShpPbgjDTl4WnCiZWuHofy1Djrzc=";
-    beta = "sha256-vnz1weMwR3V/mBNzrJ0iqnA/aifYTCucW+9kyy/0SnA=";
-    stable = "sha256-VrDqFLvK7RdnV6Yt1DILu7mV1WFcilOH5+VKlCdpXjc=";
+    corporate = "sha256-9Z0bitl/WCZEyf32/ZXgEgkyCrvKPeK0SxzFVHZDhwA=";
+    beta = "sha256-WCPeZAjzvC36TQXREjbqoPjQMSWIuqyo6CTxwNg6LDA=";
+    stable = "sha256-1DOVe65CeAujKjnIu5T3X0NE2Q++w3n+PIWsGSQYptg=";
   }.${edition};
 
   app = {
@@ -71,7 +71,8 @@ let
     stable = "";
   }.${edition};
 
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "yandex-browser-${edition}";
   inherit version;
 
