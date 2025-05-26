From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aider-chat: 0.83.1 -> 0.83.2
Date: Mon, 26 May 2025 13:03:22 +0000
Message-ID: <411109.patch.0092d4d3c613@nixpkgs.nixlore.dev>
In-Reply-To: <411109@nixpkgs.nixlore.dev>
References: <411109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411109/commits/0092d4d3c6130681e0cca4983efab7651f00c38a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 3d961c34a4fd..c320215ef204 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -125,7 +125,7 @@ let
     d.stopwords
   ]);
 
-  version = "0.83.1";
+  version = "0.83.2";
   aider-chat = buildPythonPackage {
     pname = "aider-chat";
     inherit version;
@@ -138,7 +138,7 @@ let
       owner = "Aider-AI";
       repo = "aider";
       tag = "v${version}";
-      hash = "sha256-2OHPqsS1znl7G4Z8mu8oKHNPdDr4YmSfGzXLylTgooE=";
+      hash = "sha256-fVysmaB2jGS2XJlxyFIdJmQShzxz2q4TQf8zNuCT2GE=";
     };
 
     pythonRelaxDeps = true;
