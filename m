From: "Alexander Kjeldaas" <alexander.kjeldaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: 0.82.0 -> 0.82.1
Date: Thu, 17 Apr 2025 04:30:12 +0000
Message-ID: <399378.patch.393374e5885b@nixpkgs.nixlore.dev>
In-Reply-To: <399378@nixpkgs.nixlore.dev>
References: <399378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399378/commits/393374e5885b474067b1c723efea1bd6a02a07b0
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 3b3428e8f0b6..1abfa03560e1 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -124,7 +124,7 @@ let
     ];
   };
 
-  version = "0.82.0";
+  version = "0.82.1";
   aider-chat = buildPythonPackage {
     pname = "aider-chat";
     inherit version;
@@ -137,7 +137,7 @@ let
       owner = "Aider-AI";
       repo = "aider";
       tag = "v${version}";
-      hash = "sha256-UlPYUYAYDhPPgoIvEWRLYjCe3iQ2ltH5mT3GkX+IrGI=";
+      hash = "sha256-J9znZfPcg1cLINFOCSQ6mpr/slL/jQXqenyi3a++VVE=";
     };
 
     pythonRelaxDeps = true;
