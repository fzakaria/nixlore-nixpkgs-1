From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python311Packages.omemo-dr: update meta
Date: Fri, 10 Nov 2023 07:44:56 +0000
Message-ID: <266615.patch.bec2901df159@nixpkgs.nixlore.dev>
In-Reply-To: <266615@nixpkgs.nixlore.dev>
References: <266615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266615/commits/bec2901df159a3942e66f35bec2db2631e4256f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/omemo-dr/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/omemo-dr/default.nix b/pkgs/development/python-modules/omemo-dr/default.nix
index dbf40252aeeb..d3cc03941967 100644
--- a/pkgs/development/python-modules/omemo-dr/default.nix
+++ b/pkgs/development/python-modules/omemo-dr/default.nix
@@ -14,9 +14,11 @@ buildPythonPackage rec {
     protobuf
   ];
 
-  meta = {
+  meta = with lib; {
     description = "OMEMO Double Ratchet";
-    license = lib.licenses.lgpl3;
     homepage = "https://dev.gajim.org/gajim/omemo-dr/";
+    changelog = "https://dev.gajim.org/gajim/omemo-dr/-/blob/v${version}/CHANGELOG.md";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ ];
   };
 }
