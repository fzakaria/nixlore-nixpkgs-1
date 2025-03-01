From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.oelint-parser: 7.0.0 -> 8.0.2
Date: Sat, 01 Mar 2025 22:54:38 +0000
Message-ID: <386248.patch.f9c85d9b5a2f@nixpkgs.nixlore.dev>
In-Reply-To: <386248@nixpkgs.nixlore.dev>
References: <386248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386248/commits/f9c85d9b5a2fe289bf91b8ce06552db18a0c22dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oelint-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
index 1b9528b97271..5b3f5a4afbaa 100644
--- a/pkgs/development/python-modules/oelint-parser/default.nix
+++ b/pkgs/development/python-modules/oelint-parser/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "oelint-parser";
-  version = "7.0.0";
+  version = "8.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-parser";
     tag = version;
-    hash = "sha256-NTMAgAN/YJu8vdk1AV4Ji962MIq4Wf5w+0yryz9cLh4=";
+    hash = "sha256-8MnkKSwiWbENXwa5DAsV4RppVj5CiqQjNjlgkANHajY=";
   };
 
   pythonRelaxDeps = [ "regex" ];
