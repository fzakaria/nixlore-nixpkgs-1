From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airportsdata: 20260803 -> 20261207
Date: Tue, 03 Mar 2026 12:54:58 +0000
Message-ID: <496208.patch.2850e7750d77@nixpkgs.nixlore.dev>
In-Reply-To: <496208@nixpkgs.nixlore.dev>
References: <496208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496208/commits/2850e7750d77891729f7028a2a9b49fd34ea943f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airportsdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airportsdata/default.nix b/pkgs/development/python-modules/airportsdata/default.nix
index f42f33ec571f..581fc9754269 100644
--- a/pkgs/development/python-modules/airportsdata/default.nix
+++ b/pkgs/development/python-modules/airportsdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "airportsdata";
-  version = "20260803";
+  version = "20261207";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mborsetti";
     repo = "airportsdata";
     tag = "v${version}";
-    hash = "sha256-5DoVSRfv6/vVhvSRPB95I2wEzUYBlhn9QXlN0EpHxE0=";
+    hash = "sha256-nrVsNJl+JDj92uFVeaj8r140FY/xmKaM284bz7aino0=";
   };
 
   build-system = [ setuptools ];
