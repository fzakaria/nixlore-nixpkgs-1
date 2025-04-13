From: "Dalton Caron" <dpcaron99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update pkgs/development/python-modules/python-coinmarketcap/default.nix
Date: Sun, 13 Apr 2025 23:27:36 +0000
Message-ID: <398465.patch.25e365b5ccb1@nixpkgs.nixlore.dev>
In-Reply-To: <398465@nixpkgs.nixlore.dev>
References: <398465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398465/commits/25e365b5ccb1b90284706533b859afcfa936d1ab
X-GitHub-Login: Dolphindalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 .../development/python-modules/python-coinmarketcap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-coinmarketcap/default.nix b/pkgs/development/python-modules/python-coinmarketcap/default.nix
index b92998f50b04..a677715694e4 100644
--- a/pkgs/development/python-modules/python-coinmarketcap/default.nix
+++ b/pkgs/development/python-modules/python-coinmarketcap/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "python-coinmarketcap";
   version = "0.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rsz44";
