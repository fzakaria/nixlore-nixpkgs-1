From: "Malik" <abdelmalik.najhi@hoerbiger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lizard: 1.17.30 -> 1.17.31
Date: Mon, 23 Jun 2025 10:59:11 +0000
Message-ID: <419223.patch.00daedd087bd@nixpkgs.nixlore.dev>
In-Reply-To: <419223@nixpkgs.nixlore.dev>
References: <419223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419223/commits/00daedd087bdcf96a27dc057030f2504affab8e0
X-GitHub-Login: malik-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lizard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
index c22effdc56ea..a177c8ef9f9f 100644
--- a/pkgs/development/python-modules/lizard/default.nix
+++ b/pkgs/development/python-modules/lizard/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "lizard";
-  version = "1.17.30";
+  version = "1.17.31";
   format = "setuptools";
   disabled = pythonOlder "3.7";
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "terryyin";
     repo = "lizard";
     rev = version;
-    hash = "sha256-yXiRbC85IeeNR8rWSqLTQD9qy2CzAhlDD7YeTm5Vj9c=";
+    hash = "sha256-8lu4EknyAI+gn7GOSo13RRHNogpZdgxJ9fTvy7NyIsM=";
   };
 
   propagatedBuildInputs = [
