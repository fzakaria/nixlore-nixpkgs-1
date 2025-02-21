From: "DzmitrySudnik" <dimafirst@tut.by>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [boto3] Fix src hash
Date: Fri, 21 Feb 2025 22:37:30 +0000
Message-ID: <384061.patch.a76e3b7c2cfd@nixpkgs.nixlore.dev>
In-Reply-To: <384061@nixpkgs.nixlore.dev>
References: <384061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384061/commits/a76e3b7c2cfdc61479c2cd17183f7f49b90df2ca
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it wasn't updated with the last botocore upgrade
---
 pkgs/development/python-modules/boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index eb783eff8931..6d4effa39481 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "boto";
     repo = "boto3";
     tag = version;
-    hash = "sha256-b08tC8EA6iW0O/7rseD9pTkKh/cJ2fe3xJZkEqxS6VI=";
+    hash = "sha256-mFwaZLq4lSJAOBdAZkizuyJ0kquSuxxz4SgKcdugFwg=";
   };
 
   build-system = [ setuptools ];
