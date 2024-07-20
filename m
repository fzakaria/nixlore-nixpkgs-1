From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.launchpadlib: 1.11.0 -> 2.0.0
Date: Sat, 20 Jul 2024 01:01:47 +0000
Message-ID: <328555.patch.028f21f06d42@nixpkgs.nixlore.dev>
In-Reply-To: <328555@nixpkgs.nixlore.dev>
References: <328555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328555/commits/028f21f06d42b8065338f6ce5ed58776d5101473
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/launchpadlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/launchpadlib/default.nix b/pkgs/development/python-modules/launchpadlib/default.nix
index d9a6b3b1bd56..797c3a399a73 100644
--- a/pkgs/development/python-modules/launchpadlib/default.nix
+++ b/pkgs/development/python-modules/launchpadlib/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "launchpadlib";
-  version = "1.11.0";
+  version = "2.0.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AYmMk3R3sMZKdTOK2wl3Ao1zRqigGesCPPaP7ZmFAUY=";
+    hash = "sha256-XUqQlekXc6dWXUwVlZSuMOynkv1fm4ne1FnXEUhKlss=";
   };
 
   propagatedBuildInputs = [
