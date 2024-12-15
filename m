From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.mcdreforged: 2.14.0 -> 2.14.2
Date: Sun, 15 Dec 2024 13:51:23 +0000
Message-ID: <365373.patch.803cf376b1e3@nixpkgs.nixlore.dev>
In-Reply-To: <365373@nixpkgs.nixlore.dev>
References: <365373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365373/commits/803cf376b1e35cff4708b74a0b0f9cdb9b7069be
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MCDReforged/MCDReforged/compare/refs/tags/v2.14.0...v2.14.2

Changelog: https://github.com/MCDReforged/MCDReforged/releases/tag/v2.14.2
---
 pkgs/development/python-modules/mcdreforged/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
index 6fe6d1dafcdd..47616ee254e8 100644
--- a/pkgs/development/python-modules/mcdreforged/default.nix
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "mcdreforged";
-  version = "2.14.0";
+  version = "2.14.2";
   pyproject = true;
 
   src = fetchFromGitHub {
