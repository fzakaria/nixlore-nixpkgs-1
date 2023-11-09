From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python311Packages.dissect-regf: 3.7 -> 3.8
Date: Thu, 09 Nov 2023 06:57:04 +0000
Message-ID: <266402.patch.79686f1b9768@nixpkgs.nixlore.dev>
In-Reply-To: <266402@nixpkgs.nixlore.dev>
References: <266402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266402/commits/79686f1b97683feb244b1b9a24af2b90d06d7c45
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: fox-it/dissect.regf@refs/tags/3.7...3.8

Changelog: https://github.com/fox-it/dissect.regf/releases/tag/3.8
---
 pkgs/development/python-modules/dissect-regf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-regf/default.nix b/pkgs/development/python-modules/dissect-regf/default.nix
index bc0d8798255f..9671bb33c8ab 100644
--- a/pkgs/development/python-modules/dissect-regf/default.nix
+++ b/pkgs/development/python-modules/dissect-regf/default.nix
@@ -12,9 +12,9 @@
 buildPythonPackage rec {
   pname = "dissect-regf";
   version = "3.7";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "fox-it";
