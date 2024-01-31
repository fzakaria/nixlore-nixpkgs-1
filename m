From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.georss-client: 0.15 -> 0.17
Date: Wed, 31 Jan 2024 21:19:53 +0000
Message-ID: <285371.patch.a927ecc6bdeb@nixpkgs.nixlore.dev>
In-Reply-To: <285371@nixpkgs.nixlore.dev>
References: <285371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285371/commits/a927ecc6bdebe728473198a92fe920fbb0f28a13
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exxamalte/python-georss-client/compare/refs/tags/v0.15...v0.17

Changelog: https://github.com/exxamalte/python-georss-client/releases/tag/v0.17
---
 pkgs/development/python-modules/georss-client/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/georss-client/default.nix b/pkgs/development/python-modules/georss-client/default.nix
index 5a76c38c3cfd..51d895456da3 100644
--- a/pkgs/development/python-modules/georss-client/default.nix
+++ b/pkgs/development/python-modules/georss-client/default.nix
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "georss-client";
-  version = "0.15";
+  version = "0.17";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "exxamalte";
     repo = "python-georss-client";
     rev = "refs/tags/v${version}";
-    hash = "sha256-D1ggfEDU+vlFmi1USwdHj1due0PrCQCpKF4zaarHCFs=";
+    hash = "sha256-DvQifO/jirpacWZccK4WPxnm/iYs1qT5nAYQUDoleO4=";
   };
 
   nativeBuildInputs = [
