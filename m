From: "Nydragon" <contact@ccnlc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lollypop: 1.4.39 -> 1.4.40
Date: Wed, 17 Jul 2024 18:16:17 +0000
Message-ID: <327988.patch.29c6f7ae7016@nixpkgs.nixlore.dev>
In-Reply-To: <327988@nixpkgs.nixlore.dev>
References: <327988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327988/commits/29c6f7ae70167d5c53c69664836af92c309e8c45
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant changelog:
https://gitlab.gnome.org/World/lollypop/-/tags/1.4.40
---
 pkgs/applications/audio/lollypop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/lollypop/default.nix b/pkgs/applications/audio/lollypop/default.nix
index 07e777164f2e..9a07d38e6bf2 100644
--- a/pkgs/applications/audio/lollypop/default.nix
+++ b/pkgs/applications/audio/lollypop/default.nix
@@ -28,7 +28,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lollypop";
-  version = "1.4.39";
+  version = "1.4.40";
 
   format = "other";
 
@@ -38,7 +38,7 @@ python3.pkgs.buildPythonApplication rec {
     repo = pname;
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-VPHQwy2+XR9R7toIN5sNFB91ddROlL7Scr8AKLgUzuo=";
+    hash = "sha256-hdReviNgcigXuNqJns6aPW+kixlpmRXtqrLlm/LGHBo=";
   };
 
   nativeBuildInputs = [
