From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emiluaPlugins.qt6: 1.0.3 -> 1.1.0
Date: Wed, 09 Oct 2024 01:30:36 +0000
Message-ID: <347382.patch.06047925bd9b@nixpkgs.nixlore.dev>
In-Reply-To: <347382@nixpkgs.nixlore.dev>
References: <347382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347382/commits/06047925bd9b38515504b79c4e0a2bc8709243eb
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/qt6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/emilua-plugins/qt6/default.nix b/pkgs/development/emilua-plugins/qt6/default.nix
index e8245200eccc..db8eaeeecb49 100644
--- a/pkgs/development/emilua-plugins/qt6/default.nix
+++ b/pkgs/development/emilua-plugins/qt6/default.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "emilua-qt6";
-  version = "1.0.3";
+  version = "1.1.0";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "qt6";
     rev = "v${version}";
-    hash = "sha256-azMnM17HQMzC0ExgWurQzbR3fX9EwBRSu4kVTm3U2Ic=";
+    hash = "sha256-tSVJTEPLQ5z1OPtyNiu71AZcVmgzD7oWhDI8ccctGOQ=";
   };
 
   buildInputs = with qt6Packages; [
