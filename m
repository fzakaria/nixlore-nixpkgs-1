From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] csvkit: 1.1.1 -> 1.2.0
Date: Sat, 20 Jan 2024 13:55:06 +0000
Message-ID: <282340.patch.050ecd2d3dd8@nixpkgs.nixlore.dev>
In-Reply-To: <282340@nixpkgs.nixlore.dev>
References: <282340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282340/commits/050ecd2d3dd869f8f1a8d3eaddc229140b8a92dd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csvkit/package.nix b/pkgs/by-name/cs/csvkit/package.nix
index b93f9feda64a..893d4a00327d 100644
--- a/pkgs/by-name/cs/csvkit/package.nix
+++ b/pkgs/by-name/cs/csvkit/package.nix
@@ -5,7 +5,7 @@
 
 let
   pname = "csvkit";
-  version = "1.1.1";
+  version = "1.2.0";
   pythonEnv = python3.override {
     packageOverrides = self: super: {
       sqlalchemy = super.sqlalchemy_1_4;
@@ -18,7 +18,7 @@ pythonEnv.pkgs.buildPythonApplication {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vt23t49rIq2+1urVrV3kv7Md0sVfMhGyorO2VSkEkiM=";
+    hash = "sha256-+Sc3O5e3TQ4XlXhXpdUdRCEnR15CpR5iFXKxujGgGNk=";
   };
 
   propagatedBuildInputs = with pythonEnv.pkgs; [
