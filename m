From: "Vinetos" <contact@vinetos.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minizincide: 2.5.5 -> 2.7.6
Date: Thu, 02 Nov 2023 18:50:56 +0000
Message-ID: <265073.patch.8df6f5349e14@nixpkgs.nixlore.dev>
In-Reply-To: <265073@nixpkgs.nixlore.dev>
References: <265073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265073/commits/8df6f5349e14e515dee9700b9d9468eb60b04aeb
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/minizinc/ide.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
index bacd769271e4..d7b3e3ada3cc 100644
--- a/pkgs/development/tools/minizinc/ide.nix
+++ b/pkgs/development/tools/minizinc/ide.nix
@@ -2,13 +2,13 @@
 
 mkDerivation rec {
   pname = "minizinc-ide";
-  version = "2.5.5";
+  version = "2.7.6";
 
   src = fetchFromGitHub {
     owner = "MiniZinc";
     repo = "MiniZincIDE";
     rev = version;
-    sha256 = "sha256-0U3KFRDam8psbCaEOcrwqzICAy1oBgo8SFEiR/PMqZk=";
+    sha256 = "sha256-NUGQmOkdnEZq+wr/VhjSR/IBwF565U4QlTkmpjOYJes=";
     fetchSubmodules = true;
   };
 
