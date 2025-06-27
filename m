From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yosys-ghdl: 2022.01.11 -> 0-unstable-2025-05-23
Date: Fri, 27 Jun 2025 11:06:17 +0000
Message-ID: <420498.patch.15ed1420f950@nixpkgs.nixlore.dev>
In-Reply-To: <420498@nixpkgs.nixlore.dev>
References: <420498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420498/commits/15ed1420f9506eebe28ee9ee113c2df636949d66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/yosys/plugins/ghdl.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/yosys/plugins/ghdl.nix b/pkgs/development/compilers/yosys/plugins/ghdl.nix
index a12fd62ca2f8..e5718f8e112a 100644
--- a/pkgs/development/compilers/yosys/plugins/ghdl.nix
+++ b/pkgs/development/compilers/yosys/plugins/ghdl.nix
@@ -11,15 +11,14 @@
 
 stdenv.mkDerivation {
   pname = "yosys-ghdl";
-  # This is not the latest commit, but it's the latest that builds with current stable ghdl 2.0.0
-  version = "2022.01.11";
+  version = "0-unstable-2025-05-23";
   plugin = "ghdl";
 
   src = fetchFromGitHub {
     owner = "ghdl";
     repo = "ghdl-yosys-plugin";
-    rev = "c9b05e481423c55ffcbb856fd5296701f670808c";
-    sha256 = "sha256-tT2+DXUtbJIBzBUBcyG2sz+3G+dTkciLVIczcRPr0Jw=";
+    rev = "1b97dc71377cea7e861be6625be4353c377a5fb5";
+    hash = "sha256-TFMUqIXJzgpnZ8cDlVb47btPqsCNJil0MN4Tdt83140=";
   };
 
   buildInputs = [
