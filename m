From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] added new filesystem feature
Date: Mon, 17 Mar 2025 08:25:38 +0000
Message-ID: <390605.patch.ea414ca9dd75@nixpkgs.nixlore.dev>
In-Reply-To: <390605@nixpkgs.nixlore.dev>
References: <390605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390605/commits/ea414ca9dd75ccb770594b12a6608e3ed853d522
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index a79fe0767870..b7f7b6f15555 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "isobiscuit";
-  version = "0.3.0";
+  version = "0.3.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1bdimhz7jzjj1jiz9gvl8vwrm1il1ja08n0j1g22an7s3gx10n32";
+    sha256 = "0aliv0iljs9ch38jviilhqcmns8qv3y9mgw7kfd269b00zjw8fxq";
   };
 
   propagatedBuildInputs = with python3Packages; [
