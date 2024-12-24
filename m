From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.botocore: 1.35.30 -> 1.35.87
Date: Tue, 24 Dec 2024 11:41:06 +0000
Message-ID: <367888.patch.4e8592ca85e5@nixpkgs.nixlore.dev>
In-Reply-To: <367888@nixpkgs.nixlore.dev>
References: <367888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367888/commits/4e8592ca85e5bb8455b9ff5638d904ae45d56d85
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 501ca538b4e8..7ef1852cfbfc 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -19,12 +19,12 @@
 
 buildPythonPackage rec {
   pname = "botocore";
-  version = "1.35.30"; # N.B: if you change this, change boto3 and awscli to a matching version
+  version = "1.35.87"; # N.B: if you change this, change boto3 and awscli to a matching version
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-q1NQ6KUOSNNx+i1RfWXCmkDEN4jLmhU4f5PqxaI98P0=";
+    hash = "sha256-MGLQc85BcKmUCZJw9GmGQWncGhuLPUohwUzgrpleD4k=";
   };
 
   pythonRelaxDeps = [ "urllib3" ];
