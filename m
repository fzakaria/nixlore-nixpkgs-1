From: "Mattias de Hollander" <mattias@biomatt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update url morgen to a stable link with version
Date: Mon, 18 Dec 2023 20:22:12 +0000
Message-ID: <275269.patch.33e68439260e@nixpkgs.nixlore.dev>
In-Reply-To: <275269@nixpkgs.nixlore.dev>
References: <275269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275269/commits/33e68439260e5362226f2e0a58861e8aa32c55c1
X-GitHub-Login: mdehollander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/morgen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
index f2bcd3b6a975..f895c97710d0 100644
--- a/pkgs/applications/office/morgen/default.nix
+++ b/pkgs/applications/office/morgen/default.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   pname = "morgen";
-  version = "3.0.1";
+  version = "3.1.3";
 
   src = fetchurl {
-    url = "https://download.todesktop.com/210203cqcj00tw1/morgen-${version}.deb";
-    sha256 = "sha256-lj+V5mntZzED2ZS62Uwlt/vTXwSuwzXeuEw8y/bA6og=";
+    url = "https://dl.todesktop.com/210203cqcj00tw1/versions/${version}/linux/deb";
+    sha256 = "sha256-47bcaa10b9a70b3f6ff714ae2ffd6b8534297dac7f3c357a08ce10edb6ec93b7";
   };
 
   nativeBuildInputs = [
