From: "oatbiscuits" <150420451+oatbiscuits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update zotero_7.nix
Date: Tue, 13 Feb 2024 10:46:16 +0000
Message-ID: <288503.patch.52e01254505d@nixpkgs.nixlore.dev>
In-Reply-To: <288503@nixpkgs.nixlore.dev>
References: <288503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288503/commits/52e01254505d01613b52a712233c8553931e0f47
X-GitHub-Login: oatbiscuits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated from build 51 to the latest beta build 58.
Edited `version` to properly contain the build and commit hash.
---
 pkgs/applications/office/zotero/zotero_7.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/zotero/zotero_7.nix b/pkgs/applications/office/zotero/zotero_7.nix
index 941581d22df0..4ca7f7550f2a 100644
--- a/pkgs/applications/office/zotero/zotero_7.nix
+++ b/pkgs/applications/office/zotero/zotero_7.nix
@@ -44,11 +44,11 @@
 
 stdenv.mkDerivation rec {
   pname = "zotero";
-  version = "7.0.0-beta";
+  version = "7.0.0-beta.58%2B2665090aa";
 
   src = fetchurl {
-    url = "https://download.zotero.org/client/beta/${version}.51%2B7c5600913/Zotero-${version}.51%2B7c5600913_linux-x86_64.tar.bz2";
-    hash = "sha256-zJ+jG7zlvWq+WEYOPyMIhqHPfsUe9tn0cbRyibQ7bFw=";
+    url = "https://download.zotero.org/client/beta/${version}/Zotero-${version}_linux-x86_64.tar.bz2";
+    hash = "sha256-FG/rsracFZrhFvd65Qulete3uHo8g3I8X0mYxMI5fHE=";
   };
 
   nativeBuildInputs = [
