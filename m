From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llm: remove unused arguments
Date: Fri, 11 Oct 2024 20:06:17 +0000
Message-ID: <347980.patch.8bf9451413b0@nixpkgs.nixlore.dev>
In-Reply-To: <347980@nixpkgs.nixlore.dev>
References: <347980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347980/commits/8bf9451413b020440e936e18215fb42ae0e4eb5a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index bd5a3e34a4a4..7f3f07250ae5 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -1,13 +1,9 @@
 {
   lib,
-  buildPythonApplication,
   buildPythonPackage,
   fetchFromGitHub,
-  makeWrapper,
   pytestCheckHook,
-  python,
   pythonOlder,
-  ruff,
   setuptools,
   click-default-group,
   numpy,
