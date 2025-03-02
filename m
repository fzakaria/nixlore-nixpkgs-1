From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subnetcalc: 2.5.1 -> 2.6.2
Date: Sun, 02 Mar 2025 02:31:55 +0000
Message-ID: <386293.patch.38a7301ffa84@nixpkgs.nixlore.dev>
In-Reply-To: <386293@nixpkgs.nixlore.dev>
References: <386293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386293/commits/38a7301ffa8462b0542d74bbc7a8262afb4f41ae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subnetcalc/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/subnetcalc/package.nix b/pkgs/by-name/su/subnetcalc/package.nix
index b36556668559..075e044594cb 100644
--- a/pkgs/by-name/su/subnetcalc/package.nix
+++ b/pkgs/by-name/su/subnetcalc/package.nix
@@ -4,22 +4,24 @@
   fetchFromGitHub,
   cmake,
   ninja,
+  gettext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "subnetcalc";
-  version = "2.5.1";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "dreibh";
     repo = "subnetcalc";
-    rev = "subnetcalc-${finalAttrs.version}";
-    hash = "sha256-uP2T7c5aBvOsuJK648WNWO9WmRN4WCRlAIBFYTYyUkw=";
+    tag = "subnetcalc-${finalAttrs.version}";
+    hash = "sha256-TiPnNfETb69snl/8LXaIfjAq92meahvfIWSJLSrlxcc=";
   };
 
   nativeBuildInputs = [
     cmake
     ninja
+    gettext
   ];
 
   meta = {
