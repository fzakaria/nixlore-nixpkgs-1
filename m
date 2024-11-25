From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.nsapi: 3.0.5 -> 3.1.2
Date: Mon, 25 Nov 2024 16:14:17 +0000
Message-ID: <359034.patch.edac51dc0bc1@nixpkgs.nixlore.dev>
In-Reply-To: <359034@nixpkgs.nixlore.dev>
References: <359034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359034/commits/edac51dc0bc1f209ad4740a57bb80c2233a4484d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nsapi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nsapi/default.nix b/pkgs/development/python-modules/nsapi/default.nix
index 63bd70151c89..b5270665e24e 100644
--- a/pkgs/development/python-modules/nsapi/default.nix
+++ b/pkgs/development/python-modules/nsapi/default.nix
@@ -9,15 +9,15 @@
 
 buildPythonPackage rec {
   pname = "nsapi";
-  version = "3.0.5";
+  version = "3.1.2";
   format = "setuptools";
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "aquatix";
     repo = "ns-api";
-    rev = "v${version}";
-    sha256 = "0i1zkvi4mrhkh1gxzpa54mq8mb76s9nf3jxxhpqia56nkq8f8krb";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-H8qxqzcGZ52W/HbTuKdnfnaYdZFaxzuUhrniS1zsL2w=";
   };
 
   propagatedBuildInputs = [
