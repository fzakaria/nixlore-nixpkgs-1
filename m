From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duden: 0.18.0 -> 0.19.1
Date: Wed, 28 Feb 2024 11:23:57 +0000
Message-ID: <292064.patch.e4e164bcf500@nixpkgs.nixlore.dev>
In-Reply-To: <292064@nixpkgs.nixlore.dev>
References: <292064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292064/commits/e4e164bcf5004568807991537146135a751f3c56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/duden/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/duden/default.nix b/pkgs/applications/misc/duden/default.nix
index 0d310e8c23dc..356c7e761335 100644
--- a/pkgs/applications/misc/duden/default.nix
+++ b/pkgs/applications/misc/duden/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "duden";
-  version = "0.18.0";
+  version = "0.19.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "radomirbosak";
     repo = "duden";
-    rev = version;
-    hash = "sha256-ZrarN09Znw4m6YiZxD7q7dTJ49WjmHDobLnOt8JCwvc=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-c6IItrjFVbsdYg3sDrExcxv7aRcKhd/M5hiZD+wBZ2Y=";
   };
 
   nativeBuildInputs = [
