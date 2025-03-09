From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pydal: 20250215.2 -> 20250228.1
Date: Sun, 09 Mar 2025 00:09:57 +0000
Message-ID: <388327.patch.a29308ce9fb8@nixpkgs.nixlore.dev>
In-Reply-To: <388327@nixpkgs.nixlore.dev>
References: <388327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388327/commits/a29308ce9fb835662b8482a4c65e29548bf04781
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydal/default.nix b/pkgs/development/python-modules/pydal/default.nix
index 58d448b13a17..8661a0362876 100644
--- a/pkgs/development/python-modules/pydal/default.nix
+++ b/pkgs/development/python-modules/pydal/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pydal";
-  version = "20250215.2";
+  version = "20250228.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-FbykqwXXCse8CPD6Dm/w5I8lco5XWLH3BlJJtHuU8Vk=";
+    hash = "sha256-/1FeoGXGWqVL3T54w84JUys4e9heOyXWkPdWy3MSzcA=";
   };
 
   build-system = [ setuptools ];
