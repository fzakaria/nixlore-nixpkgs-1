From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyipv8: 2.13.0 -> 3.0.0
Date: Fri, 06 Dec 2024 15:30:15 +0000
Message-ID: <362458.patch.7f7f18a16a12@nixpkgs.nixlore.dev>
In-Reply-To: <362458@nixpkgs.nixlore.dev>
References: <362458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362458/commits/7f7f18a16a129e0c530bcdbe3269b2fa85fcc536
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyipv8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyipv8/default.nix b/pkgs/development/python-modules/pyipv8/default.nix
index d4efef40e2d7..ad57f8ab09cd 100644
--- a/pkgs/development/python-modules/pyipv8/default.nix
+++ b/pkgs/development/python-modules/pyipv8/default.nix
@@ -16,11 +16,11 @@
 
 buildPythonPackage rec {
   pname = "pyipv8";
-  version = "2.13.0";
+  version = "3.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Qp5vqMa7kfSp22C5KAUvut+4YbSXMEZRsHsLevB4QvE=";
+    hash = "sha256-e8HoKKA1s93LbmvHs7gJqmCcuZZ9REenBwxKJFR6wjM=";
   };
 
   propagatedBuildInputs = [
