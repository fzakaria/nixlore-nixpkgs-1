From: "Alexander Kjeldaas" <alexander.kjeldaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] feat: update aider-chat to version 0.81.0
Date: Fri, 04 Apr 2025 20:10:49 +0000
Message-ID: <396116.patch.13b2539679ca@nixpkgs.nixlore.dev>
In-Reply-To: <396116@nixpkgs.nixlore.dev>
References: <396116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396116/commits/13b2539679ca5e1f7dedc5331bcfda51853f9875
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 5cd871b868d3..846a1a310dcd 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -123,7 +123,7 @@ let
     ];
   };
 
-  version = "0.80.0";
+  version = "0.81.0";
   aider-chat = buildPythonPackage {
     pname = "aider-chat";
     inherit version;
@@ -136,7 +136,7 @@ let
       owner = "Aider-AI";
       repo = "aider";
       tag = "v${version}";
-      hash = "sha256-W3GO5+0rprQHmn1upL3pcXuv2e9Wir6TW0tUnvZj48E=";
+      hash = "sha256-xWOXsffLAVBZvJM8PuAJ12IrmNLfXuqHrbIMtPM1leE=";
     };
 
     pythonRelaxDeps = true;
