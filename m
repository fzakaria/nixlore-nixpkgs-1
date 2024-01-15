From: "Nathaniel Brough" <nathaniel.brough@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: 2023.02.27.00 -> 2024.01.08.00
Date: Mon, 15 Jan 2024 00:29:22 +0000
Message-ID: <281047.patch.0d47817c0dc8@nixpkgs.nixlore.dev>
In-Reply-To: <281047@nixpkgs.nixlore.dev>
References: <281047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281047/commits/0d47817c0dc83c73a4e7c6e50e54fcccb1ad3938
X-GitHub-Login: nathaniel-brough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/folly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 4d98c163c6d3..7a18d1f4d7b9 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "folly";
-  version = "2023.02.27.00";
+  version = "2024.01.08.00";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "folly";
     rev = "v${version}";
-    sha256 = "sha256-DfZiVxncpKSPn9BN25d8o0/tC27+HhSG/t53WgzAT/s=";
+    sha256 = "sha256-s2havLUpmnYP6shCDtcqblGTqFq1nGsfHWd8b8A0t7Y=";
   };
 
   nativeBuildInputs = [
