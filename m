From: "GreyStinger" <jaydenandrews010@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zapzap: 5.3.1 -> 5.3.8
Date: Thu, 14 Nov 2024 01:58:21 +0000
Message-ID: <355795.patch.8d0c0beaa30b@nixpkgs.nixlore.dev>
In-Reply-To: <355795@nixpkgs.nixlore.dev>
References: <355795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355795/commits/8d0c0beaa30bc8de9ca6a7656b2f7c52dbb9bfc8
X-GitHub-Login: GreyStinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor version change + Owner moved source to a new location
---
 pkgs/by-name/za/zapzap/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index 3cbd71616a8b..3476f6fc9420 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zapzap";
-  version = "5.3.1";
+  version = "5.3.8";
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "zapzap-linux";
+    owner = "rafatosta";
     repo = "zapzap";
     rev = "refs/tags/${version}";
-    hash = "sha256-RDkuYR74vjXnPgiqDCeY6y9yQNvAWAaQfWmfs7xic9E=";
+    hash = "sha256-UIr6EYE2Y/05a3kO6waAnf6+5gb3r5UzgKaHwDbbfZw=";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -51,11 +51,11 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "WhatsApp desktop application for Linux";
-    homepage = "https://zapzap-linux.github.io/";
+    description = " WhatsApp desktop application written in Pyqt6 + PyQt6-WebEngine.";
+    homepage = "https://rtosta.com/zapzap-web/";
     mainProgram = "zapzap";
     license = licenses.gpl3Only;
-    changelog = "https://github.com/zapzap-linux/zapzap/releases/tag/${version}";
+    changelog = "https://github.com/rafatosta/zapzap/releases/tag/${version}";
     maintainers = [ maintainers.eymeric ];
   };
 }
