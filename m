From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: 0.81.0 -> 0.81.2.dev
Date: Sat, 05 Apr 2025 06:40:56 +0000
Message-ID: <396219.patch.e392690f70ae@nixpkgs.nixlore.dev>
In-Reply-To: <396219@nixpkgs.nixlore.dev>
References: <396219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396219/commits/e392690f70ae27f80193cb2abc9ee866e1cb4af5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 519738bfad42..79fa264cd34d 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -124,7 +124,7 @@ let
     ];
   };
 
-  version = "0.81.0";
+  version = "0.81.2.dev";
   aider-chat = buildPythonPackage {
     pname = "aider-chat";
     inherit version;
@@ -137,7 +137,7 @@ let
       owner = "Aider-AI";
       repo = "aider";
       tag = "v${version}";
-      hash = "sha256-xWOXsffLAVBZvJM8PuAJ12IrmNLfXuqHrbIMtPM1leE=";
+      hash = "sha256-kMBSQhhmYEvAJ7zgxkXC8aca85tEZlQuKOQa9Mx5O1Y=";
     };
 
     pythonRelaxDeps = true;
