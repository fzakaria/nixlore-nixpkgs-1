From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] python3Packages.pyrect: use the locale specification from buildPythonPackage
Date: Thu, 20 Feb 2025 22:07:24 +0000
Message-ID: <383766.patch.a93c0f72d776@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/a93c0f72d776338ddbdc7197468071d4257460ab
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrect/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyrect/default.nix b/pkgs/development/python-modules/pyrect/default.nix
index 3b673068adaa..757ad7ef886b 100644
--- a/pkgs/development/python-modules/pyrect/default.nix
+++ b/pkgs/development/python-modules/pyrect/default.nix
@@ -22,10 +22,6 @@ buildPythonPackage rec {
     pygame
   ];
 
-  preCheck = ''
-    export LC_ALL="en_US.UTF-8"
-  '';
-
   pythonImportsCheck = [ "pyrect" ];
 
   meta = with lib; {
