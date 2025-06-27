From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plover.dev: 4.0.0.dev10 -> 4.0.2
Date: Fri, 27 Jun 2025 13:26:15 +0000
Message-ID: <420529.patch.b9d31da7cb4f@nixpkgs.nixlore.dev>
In-Reply-To: <420529@nixpkgs.nixlore.dev>
References: <420529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420529/commits/b9d31da7cb4fedf47b06f46bc15e7078d9e3f779
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac23c01c09c3bf0e5d38ac10b613bc512df8a367)
---
 pkgs/applications/misc/plover/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 89c32a27b7ce..1a9e75b7cb70 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -13,7 +13,7 @@
     with python3Packages;
     mkDerivationWith buildPythonPackage rec {
       pname = "plover";
-      version = "4.0.0.dev10";
+      version = "4.0.2";
 
       meta = with lib; {
         broken = stdenv.hostPlatform.isDarwin;
@@ -28,8 +28,8 @@
       src = fetchFromGitHub {
         owner = "openstenoproject";
         repo = "plover";
-        rev = "v${version}";
-        sha256 = "sha256-oJ7+R3ZWhUbNTTAw1AfMg2ur8vW1XEbsa5FgSTam1Ns=";
+        tag = "v${version}";
+        sha256 = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";
       };
 
       # I'm not sure why we don't find PyQt5 here but there's a similar
