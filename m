From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.python-crontab: disable failing test
Date: Mon, 15 Jan 2024 14:24:53 +0000
Message-ID: <281147.patch.90f8fd06c84a@nixpkgs.nixlore.dev>
In-Reply-To: <281147@nixpkgs.nixlore.dev>
References: <281147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281147/commits/90f8fd06c84a3b0b221c57ee2b1ec2914db6fcf2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-crontab/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-crontab/default.nix b/pkgs/development/python-modules/python-crontab/default.nix
index 0cbb5666bb05..8af332aa316b 100644
--- a/pkgs/development/python-modules/python-crontab/default.nix
+++ b/pkgs/development/python-modules/python-crontab/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
     "test_03_usage"
     # Test is assuming $CURRENT_YEAR is not a leap year
     "test_19_frequency_at_month"
+    "test_20_frequency_at_year"
   ];
 
   pythonImportsCheck = [
