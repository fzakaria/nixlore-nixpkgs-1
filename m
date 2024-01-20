From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eddy: 1.2.1 -> 3.6
Date: Sat, 20 Jan 2024 05:28:40 +0000
Message-ID: <282232.patch.9ce0e1dcaf10@nixpkgs.nixlore.dev>
In-Reply-To: <282232@nixpkgs.nixlore.dev>
References: <282232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282232/commits/9ce0e1dcaf106deec0d43cfb5b0ed8c9828fe7f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/eddy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
index 6dac49fc5d15..f8ee5bf288d0 100644
--- a/pkgs/applications/graphics/eddy/default.nix
+++ b/pkgs/applications/graphics/eddy/default.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "eddy";
-  version = "1.2.1";
+  version = "3.6";
 
   src = fetchFromGitHub {
     owner = "obdasystems";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "12j77bbva5py9bd57c80cmjvf8vll40h19n81h16lvv2r2r7jynh";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-vRmLUIqU0qfcnKzymBGb9gfM/uQiAcUHUnyz8iH/GrM=";
   };
 
   propagatedBuildInputs = [
