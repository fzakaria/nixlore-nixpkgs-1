From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hyfetch: 1.4.11 -> 1.99.0
Date: Wed, 23 Oct 2024 22:05:18 +0000
Message-ID: <350800.patch.beed7cee4ea4@nixpkgs.nixlore.dev>
In-Reply-To: <350800@nixpkgs.nixlore.dev>
References: <350800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350800/commits/beed7cee4ea46e3c99f11cd8865319add5cee542
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyfetch/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
index 2e906541bda1..c83bf1d697c2 100644
--- a/pkgs/by-name/hy/hyfetch/package.nix
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "hyfetch";
-  version = "1.4.11";
+  version = "1.99.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "hykilpikonna";
     repo = "hyfetch";
     rev = "refs/tags/${version}";
-    hash = "sha256-xzN/tbS5BUvpKeozesE99gNp3NRDjvf4Qx7BHLc4svo=";
+    hash = "sha256-GL1/V+LgSXJ4b28PfinScDrJhU9VDa4pVi24zWEzbAk=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -44,3 +44,5 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with maintainers; [ yisuidenghua ];
   };
 }
+
+
