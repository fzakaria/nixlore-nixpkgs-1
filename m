From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.forbiddenfruit: add changelog to meta
Date: Tue, 04 Jun 2024 11:45:08 +0000
Message-ID: <317170.patch.59435f1fa3f8@nixpkgs.nixlore.dev>
In-Reply-To: <317170@nixpkgs.nixlore.dev>
References: <317170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317170/commits/59435f1fa3f820634b192da10e1917840f566a6e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/forbiddenfruit/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/forbiddenfruit/default.nix b/pkgs/development/python-modules/forbiddenfruit/default.nix
index a9222152c26e..178f97c0f3d6 100644
--- a/pkgs/development/python-modules/forbiddenfruit/default.nix
+++ b/pkgs/development/python-modules/forbiddenfruit/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "clarete";
     repo = "forbiddenfruit";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-yHIZsVn2UVmWeBNIzWDE6AOwAXZilPqXo+bVtXqGkJk=";
   };
 
@@ -39,9 +39,11 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Patch python built-in objects";
     homepage = "https://github.com/clarete/forbiddenfruit";
+    changelog = "https://github.com/clarete/forbiddenfruit/releases/tag/${version}";
     license = with licenses; [
       mit
       gpl3Plus
     ];
+    maintainers = with maintainers; [ ];
   };
 }
