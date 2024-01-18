From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyasyncore: fix license
Date: Thu, 18 Jan 2024 00:12:40 +0000
Message-ID: <281655.patch.697b3ed06f9d@nixpkgs.nixlore.dev>
In-Reply-To: <281655@nixpkgs.nixlore.dev>
References: <281655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281655/commits/697b3ed06f9df7a356d02047516c459c7d435d84
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyasyncore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyasyncore/default.nix b/pkgs/development/python-modules/pyasyncore/default.nix
index 716076e4e34f..2acdd9ba5396 100644
--- a/pkgs/development/python-modules/pyasyncore/default.nix
+++ b/pkgs/development/python-modules/pyasyncore/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Make asyncore available for Python 3.12 onwards";
     homepage = "https://github.com/simonrob/pyasyncore";
-    license = licenses.unfree; # FIXME: nix-init did not found a license
+    license = licenses.psfl;
     maintainers = with maintainers; [ ];
   };
 }
