From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.curated-tokenizers: 0.0.9 -> 2.0.0
Date: Thu, 24 Apr 2025 22:09:13 +0000
Message-ID: <401572.patch.c4180aa56185@nixpkgs.nixlore.dev>
In-Reply-To: <401572@nixpkgs.nixlore.dev>
References: <401572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401572/commits/c4180aa56185c47325190b2142640b08ef126327
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/curated-tokenizers/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
index 77f4a77f906b..2b206e00d600 100644
--- a/pkgs/development/python-modules/curated-tokenizers/default.nix
+++ b/pkgs/development/python-modules/curated-tokenizers/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "curated-tokenizers";
-  version = "0.0.9";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "curated-tokenizers";
     tag = "v${version}";
-    hash = "sha256-P8kpPnaU3el7sc/vUn4waQN+JV7F9b49i6BtC4BFfIg=";
+    hash = "sha256-VkDV/9c5b8TzYlthCZ38ufbrne4rihtkmkZ/gyAQXLE=";
     fetchSubmodules = true;
   };
 
@@ -49,7 +49,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Lightweight piece tokenization library";
     homepage = "https://github.com/explosion/curated-tokenizers";
-    changelog = "https://github.com/explosion/curated-tokenizers/releases/tag/v${version}";
+    changelog = "https://github.com/explosion/curated-tokenizers/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ danieldk ];
   };
