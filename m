From: "Remy van Velthuijsen" <remy@remysplace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddev: add remyvv as maintainer
Date: Thu, 06 Feb 2025 09:57:22 +0000
Message-ID: <379796.patch.c9e03a8eda11@nixpkgs.nixlore.dev>
In-Reply-To: <379796@nixpkgs.nixlore.dev>
References: <379796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379796/commits/c9e03a8eda110dcae3a70af88533f3ff949f72ee
X-GitHub-Login: remyvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddev/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
index 02a1eb65616c..1508c5c40c22 100644
--- a/pkgs/by-name/dd/ddev/package.nix
+++ b/pkgs/by-name/dd/ddev/package.nix
@@ -38,6 +38,6 @@ buildGoModule rec {
     license = licenses.asl20;
     platforms = platforms.unix;
     mainProgram = "ddev";
-    maintainers = [ ];
+    maintainers = with maintainers; [ remyvv ];
   };
 }
