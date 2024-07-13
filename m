From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] root: format shell.nix
Date: Sat, 13 Jul 2024 14:06:18 +0000
Message-ID: <326832.patch.b80884dcae0f@nixpkgs.nixlore.dev>
In-Reply-To: <326832@nixpkgs.nixlore.dev>
References: <326832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326832/commits/b80884dcae0fa6fd2d089f7692f24bc9fbab9dc2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 shell.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/shell.nix b/shell.nix
index d9e94eb2816d..b6480290b650 100644
--- a/shell.nix
+++ b/shell.nix
@@ -17,8 +17,8 @@ let
 
   pkgs = import nixpkgs {
     inherit system;
-    config = {};
-    overlays = [];
+    config = { };
+    overlays = [ ];
   };
 in
 pkgs.mkShellNoCC {
