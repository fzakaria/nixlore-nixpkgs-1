From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] awscli: 1.34.30 -> 1.36.28
Date: Tue, 24 Dec 2024 11:41:05 +0000
Message-ID: <367888.patch.5c135237c92a@nixpkgs.nixlore.dev>
In-Reply-To: <367888@nixpkgs.nixlore.dev>
References: <367888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367888/commits/5c135237c92a72a53b83abb58285759065bc2d55
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 1d5b159627e0..b3122f3c8b05 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -14,12 +14,12 @@ let
     pname = "awscli";
     # N.B: if you change this, change botocore and boto3 to a matching version too
     # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.34.30";
+    version = "1.36.28";
     pyproject = true;
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-7RdAqXdCnS7dzkGQHJHclR2KuBbSbd+epGMQDbDlYxY=";
+      hash = "sha256-diielICQcBh1UkiYJuejiaguJV7Ht2YfoHUFktOXYtk=";
     };
 
     pythonRelaxDeps = [
