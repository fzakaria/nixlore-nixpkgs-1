From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.mathcomp: 2.3.0 -> 2.4.0
Date: Mon, 14 Apr 2025 16:26:17 +0000
Message-ID: <398611.patch.4c81a4f947b1@nixpkgs.nixlore.dev>
In-Reply-To: <398611@nixpkgs.nixlore.dev>
References: <398611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398611/commits/4c81a4f947b1259eaebab024e266ac5f7e3e5898
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/mathcomp/default.nix          | 91 ++++---------------
 1 file changed, 19 insertions(+), 72 deletions(-)

diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index c3c06e438da5..f231fd0dcb35 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -34,80 +34,27 @@ let
       inherit (lib.versions) range;
     in
     lib.switch coq.coq-version [
-      {
-        case = range "8.19" "9.0";
-        out = "2.3.0";
-      }
-      {
-        case = range "8.17" "8.20";
-        out = "2.2.0";
-      }
-      {
-        case = range "8.17" "8.18";
-        out = "2.1.0";
-      }
-      {
-        case = range "8.17" "8.18";
-        out = "2.0.0";
-      }
-      {
-        case = range "8.19" "8.20";
-        out = "1.19.0";
-      }
-      {
-        case = range "8.17" "8.18";
-        out = "1.18.0";
-      }
-      {
-        case = range "8.15" "8.18";
-        out = "1.17.0";
-      }
-      {
-        case = range "8.13" "8.18";
-        out = "1.16.0";
-      }
-      {
-        case = range "8.14" "8.16";
-        out = "1.15.0";
-      }
-      {
-        case = range "8.11" "8.15";
-        out = "1.14.0";
-      }
-      {
-        case = range "8.11" "8.15";
-        out = "1.13.0";
-      }
-      {
-        case = range "8.10" "8.13";
-        out = "1.12.0";
-      }
-      {
-        case = range "8.7" "8.12";
-        out = "1.11.0";
-      }
-      {
-        case = range "8.7" "8.11";
-        out = "1.10.0";
-      }
-      {
-        case = range "8.7" "8.11";
-        out = "1.9.0";
-      }
-      {
-        case = range "8.7" "8.9";
-        out = "1.8.0";
-      }
-      {
-        case = range "8.6" "8.9";
-        out = "1.7.0";
-      }
-      {
-        case = range "8.5" "8.7";
-        out = "1.6.4";
-      }
+      { case = range "8.19" "9.0";  out = "2.4.0"; }
+      { case = range "8.17" "8.20"; out = "2.2.0"; }
+      { case = range "8.17" "8.18"; out = "2.1.0"; }
+      { case = range "8.17" "8.18"; out = "2.0.0"; }
+      { case = range "8.19" "8.20"; out = "1.19.0"; }
+      { case = range "8.17" "8.18"; out = "1.18.0"; }
+      { case = range "8.15" "8.18"; out = "1.17.0"; }
+      { case = range "8.13" "8.18"; out = "1.16.0"; }
+      { case = range "8.14" "8.16"; out = "1.15.0"; }
+      { case = range "8.11" "8.15"; out = "1.14.0"; }
+      { case = range "8.11" "8.15"; out = "1.13.0"; }
+      { case = range "8.10" "8.13"; out = "1.12.0"; }
+      { case = range "8.7" "8.12";  out = "1.11.0"; }
+      { case = range "8.7" "8.11";  out = "1.10.0"; }
+      { case = range "8.7" "8.11";  out = "1.9.0"; }
+      { case = range "8.7" "8.9";   out = "1.8.0"; }
+      { case = range "8.6" "8.9";   out = "1.7.0"; }
+      { case = range "8.5" "8.7";   out = "1.6.4"; }
     ] null;
   release = {
+    "2.4.0".sha256 = "sha256-A1XgLLwZRvKS8QyceCkSQa7ue6TYyf5fMft5gSx9NOs=";
     "2.3.0".sha256 = "sha256-wa6OBig8rhAT4iwupSylyCAMhO69rADa0MQIX5zzL+Q=";
     "2.2.0".sha256 = "sha256-SPyWSI5kIP5w7VpgnQ4vnK56yEuWnJylNQOT7M77yoQ=";
     "2.1.0".sha256 = "sha256-XDLx0BIkVRkSJ4sGCIE51j3rtkSGemNTs/cdVmTvxqo=";
