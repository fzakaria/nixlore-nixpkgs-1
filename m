From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] critcl: 3.2 -> 3.3.1
Date: Sun, 27 Oct 2024 09:36:34 +0000
Message-ID: <351609.patch.ca87f77f998c@nixpkgs.nixlore.dev>
In-Reply-To: <351609@nixpkgs.nixlore.dev>
References: <351609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351609/commits/ca87f77f998c51b6297b307f1a0bdf725c47b64e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/critcl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/critcl/default.nix b/pkgs/development/tcl-modules/critcl/default.nix
index 4dda4292eb64..a1d69dbe246c 100644
--- a/pkgs/development/tcl-modules/critcl/default.nix
+++ b/pkgs/development/tcl-modules/critcl/default.nix
@@ -7,13 +7,13 @@
 
 mkTclDerivation rec {
   pname = "critcl";
-  version = "3.2";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "andreas-kupries";
     repo = "critcl";
     rev = version;
-    hash = "sha256-IxScn9ZTlqD9mG9VJLG+TtplLFhhahOiFhQCjxp22Uk=";
+    hash = "sha256-LBTAuwTrvwj42vo/TXVSUK8euxHgvSLai23e1jmhMso=";
   };
 
   buildInputs = [
