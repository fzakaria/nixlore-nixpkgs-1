From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.types-retry: 0.9.9.20241221 -> 0.9.9.20250322
Date: Sat, 22 Mar 2025 07:49:59 +0000
Message-ID: <392026.patch.165b79ff3cd5@nixpkgs.nixlore.dev>
In-Reply-To: <392026@nixpkgs.nixlore.dev>
References: <392026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392026/commits/165b79ff3cd59c96ef4be459562128b92d3385d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-retry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-retry/default.nix b/pkgs/development/python-modules/types-retry/default.nix
index 04eed20ab8e5..419fc5f43a60 100644
--- a/pkgs/development/python-modules/types-retry/default.nix
+++ b/pkgs/development/python-modules/types-retry/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "types-retry";
-  version = "0.9.9.20241221";
+  version = "0.9.9.20250322";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "types_retry";
     inherit version;
-    hash = "sha256-661tSVpaBKsNBtQVamZVKMO4SoRhqgGd1uXT4zwqoeA=";
+    hash = "sha256-LqpvS4MsGHEhBWmIu+bS0Lb06wNjH9yXUuKsKAL3tyY=";
   };
 
   # Modules doesn't have tests
