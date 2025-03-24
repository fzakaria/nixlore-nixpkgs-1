From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stable-baselines3: 2.5.0 -> 2.6.0
Date: Mon, 24 Mar 2025 16:15:42 +0000
Message-ID: <392762.patch.afc4224b267a@nixpkgs.nixlore.dev>
In-Reply-To: <392762@nixpkgs.nixlore.dev>
References: <392762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392762/commits/afc4224b267ab7b472e6d184f22d05dbf0e2e138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DLR-RM/stable-baselines3/compare/refs/tags/v2.5.0...v2.6.0

Changelog: https://github.com/DLR-RM/stable-baselines3/releases/tag/v2.6.0
---
 pkgs/development/python-modules/stable-baselines3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
index 2963770bf252..a5f5e6a1e5c6 100644
--- a/pkgs/development/python-modules/stable-baselines3/default.nix
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -22,14 +22,14 @@
 }:
 buildPythonPackage rec {
   pname = "stable-baselines3";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DLR-RM";
     repo = "stable-baselines3";
     tag = "v${version}";
-    hash = "sha256-4KOF/3/PxHHSo95zaqtPy5+h53VcUsMhSx85tGvXV2o=";
+    hash = "sha256-VnoQ8cKqPcZPpR9c3M6xJDdG7gnO9fxIa4v2kxd9Nzg=";
   };
 
   build-system = [ setuptools ];
