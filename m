From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duden: 0.18.0 -> 0.19.1
Date: Mon, 26 Feb 2024 21:16:36 +0000
Message-ID: <291670.patch.caffb2a5a42c@nixpkgs.nixlore.dev>
In-Reply-To: <291670@nixpkgs.nixlore.dev>
References: <291670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291670/commits/caffb2a5a42c6031a934fcdab5da94976d4f629e
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/duden/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/duden/default.nix b/pkgs/applications/misc/duden/default.nix
index 0d310e8c23dc..fe33ae3ebfb6 100644
--- a/pkgs/applications/misc/duden/default.nix
+++ b/pkgs/applications/misc/duden/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "duden";
-  version = "0.18.0";
-  format = "pyproject";
+  version = "0.19.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "radomirbosak";
     repo = "duden";
     rev = version;
-    hash = "sha256-ZrarN09Znw4m6YiZxD7q7dTJ49WjmHDobLnOt8JCwvc=";
+    hash = "sha256-c6IItrjFVbsdYg3sDrExcxv7aRcKhd/M5hiZD+wBZ2Y=";
   };
 
   nativeBuildInputs = [
