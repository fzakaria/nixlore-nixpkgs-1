From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] picocrypt: 1.34 -> 1.35
Date: Sun, 21 Jul 2024 06:22:51 +0000
Message-ID: <328835.patch.1320d3fec28e@nixpkgs.nixlore.dev>
In-Reply-To: <328835@nixpkgs.nixlore.dev>
References: <328835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328835/commits/1320d3fec28e30236d26b9e92014854175b93968
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2facc932f71bb07e95dde4eb23b0bed6b5a3a226)
---
 pkgs/by-name/pi/picocrypt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picocrypt/package.nix b/pkgs/by-name/pi/picocrypt/package.nix
index bd0fce2518d5..f136ceb65e95 100644
--- a/pkgs/by-name/pi/picocrypt/package.nix
+++ b/pkgs/by-name/pi/picocrypt/package.nix
@@ -16,13 +16,13 @@
 
 buildGoModule rec {
   pname = "picocrypt";
-  version = "1.34";
+  version = "1.35";
 
   src = fetchFromGitHub {
     owner = "Picocrypt";
     repo = "Picocrypt";
     rev = version;
-    hash = "sha256-TO72s8v0cpyKjvi0b74vux3+VzTfW540Drtr2bD5xVw=";
+    hash = "sha256-0dzJtwJ588c0ldf97u/J2zHkxWr176p6/FLCzMXgjQ0=";
   };
 
   sourceRoot = "${src.name}/src";
