From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.bleak-retry-connector: 3.9.0 -> 3.10.0
Date: Mon, 19 May 2025 06:29:45 +0000
Message-ID: <408611.patch.ccac8623a9f3@nixpkgs.nixlore.dev>
In-Reply-To: <408611@nixpkgs.nixlore.dev>
References: <408611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408611/commits/ccac8623a9f3866db696a8d17bfb2ab213811810
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bleak-retry-connector/compare/refs/tags/v3.9.0...refs/tags/v3.10.0

Changelog: https://github.com/bluetooth-devices/bleak-retry-connector/blob/v3.10.0/CHANGELOG.md
---
 .../python-modules/bleak-retry-connector/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bleak-retry-connector/default.nix b/pkgs/development/python-modules/bleak-retry-connector/default.nix
index 9d18f221997c..ed46751574eb 100644
--- a/pkgs/development/python-modules/bleak-retry-connector/default.nix
+++ b/pkgs/development/python-modules/bleak-retry-connector/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "bleak-retry-connector";
-  version = "3.9.0";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bleak-retry-connector";
     tag = "v${version}";
-    hash = "sha256-weZ44YhbCoDRByzta/tkl1maEuxewS+53jxFRDHK6so=";
+    hash = "sha256-VJYEda5trf2Q8TrZkHy2AwreSuYdD5KK9JMLrfKKgiE=";
   };
 
   build-system = [ poetry-core ];
