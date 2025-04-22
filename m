From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools: 78.1.0 -> 79.0.0
Date: Tue, 22 Apr 2025 02:18:51 +0000
Message-ID: <400714.patch.cf5dfbeec588@nixpkgs.nixlore.dev>
In-Reply-To: <400714@nixpkgs.nixlore.dev>
References: <400714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400714/commits/cf5dfbeec58882755668d8032365f1f1f21a0f46
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://setuptools.pypa.io/en/stable/history.html#v79-0-0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/setuptools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 3629d5a3aa2d..cd163d95b192 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "setuptools";
-  version = "78.1.0";
+  version = "79.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "setuptools";
     tag = "v${version}";
-    hash = "sha256-6vJ7nzpbm34cpso21Pnh9Ej9AhJa+4/K22XrwuF0R3k=";
+    hash = "sha256-7ZwKhmBTFXj/fKE9J9b4UaERF9dVUqcJ8n7zvlN8bpY=";
   };
 
   patches = [
