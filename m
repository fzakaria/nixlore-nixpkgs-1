From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstwriter: 0.1 -> 0.2
Date: Wed, 21 Aug 2024 08:30:19 +0000
Message-ID: <336289.patch.a957136bfd6e@nixpkgs.nixlore.dev>
In-Reply-To: <336289@nixpkgs.nixlore.dev>
References: <336289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336289/commits/a957136bfd6ea458327b911bdf4c432965a2240d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bzero/typstwriter/compare/V0.1...V0.2

Changelog: https://github.com/Bzero/typstwriter/releases/tag/V0.2
---
 pkgs/by-name/ty/typstwriter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typstwriter/package.nix b/pkgs/by-name/ty/typstwriter/package.nix
index e5087a62039a..0eaecd73880e 100644
--- a/pkgs/by-name/ty/typstwriter/package.nix
+++ b/pkgs/by-name/ty/typstwriter/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "typstwriter";
-  version = "0.1";
+  version = "0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bzero";
     repo = "typstwriter";
     rev = "V${version}";
-    hash = "sha256-xgBBZTViMzYgxaYb24druUwLqVWdf9utCETC+goLqYk=";
+    hash = "sha256-LhK1e6q7nmk13ZW55/1uEKhg7stQLIs+2bdFJDc24bg=";
   };
 
   build-system = [ python3.pkgs.flit-core ];
