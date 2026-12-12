From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncmy: 0.2.18 -> 0.3.0
Date: Sat, 12 Dec 2026 11:00:04 +0000
Message-ID: <601247.patch.74f59e03121f@nixpkgs.nixlore.dev>
In-Reply-To: <601247@nixpkgs.nixlore.dev>
References: <601247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601247/commits/74f59e03121f8d13d309103106ec21497a029940
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/long2ice/asyncmy/compare/v0.2.18...v0.3.0

Changelog: https://github.com/long2ice/asyncmy/releases/tag/v0.3.0
---
 pkgs/development/python-modules/asyncmy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncmy/default.nix b/pkgs/development/python-modules/asyncmy/default.nix
index 9a5f9ea34cfc..c87bb6d79f38 100644
--- a/pkgs/development/python-modules/asyncmy/default.nix
+++ b/pkgs/development/python-modules/asyncmy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncmy";
-  version = "0.2.18";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "long2ice";
     repo = "asyncmy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MuI3cG4eobDb8PRjcqld00PgzQpmRY+LITq8MWC7QMw=";
+    hash = "sha256-Dlly3MjAkE/j/ssbuql7ytsoHR4FYfYSblFT4NQPvb4=";
   };
 
   build-system = [
