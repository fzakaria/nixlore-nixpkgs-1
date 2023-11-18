From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.nengo: add changelog to meta
Date: Sat, 18 Nov 2023 07:07:38 +0000
Message-ID: <268243.patch.9abe68d9a124@nixpkgs.nixlore.dev>
In-Reply-To: <268243@nixpkgs.nixlore.dev>
References: <268243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268243/commits/9abe68d9a1249594179430b2413b99e5755d9a85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nengo/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nengo/default.nix b/pkgs/development/python-modules/nengo/default.nix
index 529f63c21907..12097fdc2961 100644
--- a/pkgs/development/python-modules/nengo/default.nix
+++ b/pkgs/development/python-modules/nengo/default.nix
@@ -29,8 +29,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "A Python library for creating and simulating large-scale brain models";
-    homepage    = "https://nengo.ai/";
-    license     = licenses.unfreeRedistributable;
+    homepage = "https://nengo.ai/";
+    changelog = "https://github.com/nengo/nengo/blob/v${version}/CHANGES.rst";
+    license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [ arjix ];
   };
 }
