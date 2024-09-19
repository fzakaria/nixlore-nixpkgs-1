From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.cython: set strictDeps to true
Date: Thu, 19 Sep 2024 03:43:02 +0000
Message-ID: <342949.patch.769509f2e3f0@nixpkgs.nixlore.dev>
In-Reply-To: <342949@nixpkgs.nixlore.dev>
References: <342949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342949/commits/769509f2e3f065e390c17dadc42fe83d59c944a0
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index b2ec85b7e02a..e65c163b4265 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
   # Temporary solution
   doCheck = false;
 
+  strictDeps = true;
+
   checkPhase =
     let
       excludedTests =
