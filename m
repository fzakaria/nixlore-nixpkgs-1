From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-dns: 0.35.0 -> 0.35.1
Date: Tue, 27 May 2025 14:35:21 +0000
Message-ID: <411425.patch.1e2b75e63493@nixpkgs.nixlore.dev>
In-Reply-To: <411425@nixpkgs.nixlore.dev>
References: <411425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411425/commits/1e2b75e63493404631d3ecd80a5699aef508047b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/python-dns/blob/v0.35.1/CHANGELOG.md
---
 .../python-modules/google-cloud-dns/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-dns/default.nix b/pkgs/development/python-modules/google-cloud-dns/default.nix
index 0bc3237aad09..5e1eae819e12 100644
--- a/pkgs/development/python-modules/google-cloud-dns/default.nix
+++ b/pkgs/development/python-modules/google-cloud-dns/default.nix
@@ -12,14 +12,15 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-dns";
-  version = "0.35.0";
+  version = "0.35.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-CsRNqesPoLEilRPNiIB0q9AhGZLEBCMAr9HBbUFHRVM=";
+    pname = "google_cloud_dns";
+    inherit version;
+    hash = "sha256-lU9EYV16tv/NBjJOL552D5awffH83bAkuaEJ0LMwqR8=";
   };
 
   build-system = [ setuptools ];
