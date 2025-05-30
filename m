From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.namex: 0.0.9 -> 0.1.0
Date: Fri, 30 May 2025 11:43:28 +0000
Message-ID: <412318.patch.abb801a9df37@nixpkgs.nixlore.dev>
In-Reply-To: <412318@nixpkgs.nixlore.dev>
References: <412318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412318/commits/abb801a9df37bc8725531ccef1d4c53d3505b125
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/namex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/namex/default.nix b/pkgs/development/python-modules/namex/default.nix
index 13b161d2e267..56d369e468d1 100644
--- a/pkgs/development/python-modules/namex/default.nix
+++ b/pkgs/development/python-modules/namex/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "namex";
-  version = "0.0.9";
+  version = "0.1.0";
   pyproject = true;
 
   # Not using fetchFromGitHub because the repo does not have any tag/release
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-it/qnaXOpb6PTmMjSbRmnjAXLHhZ4f2XRZ/fOxdGklM=";
+    hash = "sha256-EX8DzNMCzEjj9cWKKWg49ricg0VauGg6HoXypDCqQwY=";
   };
 
   build-system = [
