From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.incomfort-client: 0.5.0 -> 0.6.1
Date: Mon, 10 Jun 2024 05:50:31 +0000
Message-ID: <318701.patch.74b2e51e8d9a@nixpkgs.nixlore.dev>
In-Reply-To: <318701@nixpkgs.nixlore.dev>
References: <318701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318701/commits/74b2e51e8d9aaa729c84e5a056f037653612c51d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/incomfort-client/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/incomfort-client/default.nix b/pkgs/development/python-modules/incomfort-client/default.nix
index d0db1936ba06..e3eb5f97947a 100644
--- a/pkgs/development/python-modules/incomfort-client/default.nix
+++ b/pkgs/development/python-modules/incomfort-client/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "incomfort-client";
-  version = "0.5.0";
+  version = "0.6.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-kdPue3IfF85O+0dgvX+dN6S4WoQmjxdCfwfv83SnO8E=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-HWooJ18aOps+3/zpn1k6tWSOD0DSsTDs0Nm+iHb/p2w=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
