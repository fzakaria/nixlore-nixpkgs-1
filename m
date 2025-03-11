From: "Philip White" <pmw@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: 2.24.16 -> 2.24.22
Date: Tue, 11 Mar 2025 22:48:41 +0000
Message-ID: <389108.patch.6dd39fc783f8@nixpkgs.nixlore.dev>
In-Reply-To: <389108@nixpkgs.nixlore.dev>
References: <389108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389108/commits/6dd39fc783f8b1e6313f2754a9584f3064cd0357
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index b66e42437564..79e11a3fd474 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -64,14 +64,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "awscli2";
-  version = "2.24.16"; # N.B: if you change this, check if overrides are still up-to-date
+  version = "2.24.22"; # N.B: if you change this, check if overrides are still up-to-date
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cli";
     tag = version;
-    hash = "sha256-WbCJ3sBCI5wC6QbxY1KKNpJ8hkK6yhonq7F2Gzxw8DA=";
+    hash = "sha256-cqDBUwc9E9TPN5E4CaCxc5sAZgCXalgl2ejGftyzV1k=";
   };
 
   postPatch = ''
