From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/eth-account/default.nix
Date: Wed, 11 Sep 2024 15:35:05 +0000
Message-ID: <341210.patch.365ab88793c8@nixpkgs.nixlore.dev>
In-Reply-To: <341210@nixpkgs.nixlore.dev>
References: <341210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341210/commits/365ab88793c8a7d14480605e710093886b519403
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/development/python-modules/eth-account/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
index c238c994a8ed..2caee296d282 100644
--- a/pkgs/development/python-modules/eth-account/default.nix
+++ b/pkgs/development/python-modules/eth-account/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     hash = "sha256-657l7M7euUGXXKTrQyB/kVA4miyePr310enhkaSBJss=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     bitarray
     eth-abi
     eth-keyfile
