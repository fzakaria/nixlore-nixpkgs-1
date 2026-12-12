From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dask: 2026.8.0 -> 2026.11.0
Date: Sat, 12 Dec 2026 11:24:12 +0000
Message-ID: <601262.patch.3a6e77f763b6@nixpkgs.nixlore.dev>
In-Reply-To: <601262@nixpkgs.nixlore.dev>
References: <601262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601262/commits/3a6e77f763b6c169a492a24c9f29caf06465cb5b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212112412.4FU4orsIKbzH7ssnNEDZH140VH9cfFuYegtARwrocuc@z>

Diff: https://github.com/dask/dask/compare/2026.8.0...2026.11.0

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 pkgs/development/python-modules/dask/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index 190745a85582..46766c26f65e 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -44,14 +44,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dask";
-  version = "2026.8.0";
+  version = "2026.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask";
     tag = finalAttrs.version;
-    hash = "sha256-DFPd46cBirwztmZJvRKS8u5qvYMEIWfy90QR2AeBu3c=";
+    hash = "sha256-WqpGzzFwXGSrUJMPlF3lUpBQVfSLNwYF3tEtW+UTaQA=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
