From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mcdreforged: 2.13.2 -> 2.14.0
Date: Sun, 15 Dec 2024 13:51:19 +0000
Message-ID: <365373.patch.1140c2d192ff@nixpkgs.nixlore.dev>
In-Reply-To: <365373@nixpkgs.nixlore.dev>
References: <365373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365373/commits/1140c2d192ffa605bf93492622e43575e6e0781e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MCDReforged/MCDReforged/compare/refs/tags/v2.13.2...v2.14.0

Changelog: https://github.com/MCDReforged/MCDReforged/releases/tag/v2.14.0
---
 pkgs/by-name/mc/mcdreforged/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
index 947f4a90b0fa..db9e9d6d98ed 100644
--- a/pkgs/by-name/mc/mcdreforged/package.nix
+++ b/pkgs/by-name/mc/mcdreforged/package.nix
@@ -8,7 +8,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "mcdreforged";
-  version = "2.13.2";
+  version = "2.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -31,6 +31,7 @@ python3.pkgs.buildPythonApplication rec {
     resolvelib
     ruamel-yaml
     typing-extensions
+    pathspec
   ];
 
   nativeCheckInputs = [ python3.pkgs.pytestCheckHook ];
