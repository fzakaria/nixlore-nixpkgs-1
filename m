From: "Alexander Kjeldaas" <alexander.kjeldaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chore: update aider-chat to version 0.81.1
Date: Fri, 04 Apr 2025 20:10:50 +0000
Message-ID: <396116.patch.f220f392c9d4@nixpkgs.nixlore.dev>
In-Reply-To: <396116@nixpkgs.nixlore.dev>
References: <396116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396116/commits/f220f392c9d4d35bfc2850084255ab24eb80b540
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 846a1a310dcd..0d92689537c6 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -123,7 +123,7 @@ let
     ];
   };
 
-  version = "0.81.0";
+  version = "0.81.1";
   aider-chat = buildPythonPackage {
     pname = "aider-chat";
     inherit version;
@@ -136,7 +136,7 @@ let
       owner = "Aider-AI";
       repo = "aider";
       tag = "v${version}";
-      hash = "sha256-xWOXsffLAVBZvJM8PuAJ12IrmNLfXuqHrbIMtPM1leE=";
+      hash = "sha256-TNSdsJBmF/9OCkFe1dZV0y7X2FSTjgp3YV4HGlA9GMc=";
     };
 
     pythonRelaxDeps = true;
