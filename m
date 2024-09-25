From: "Chris Montgomery" <chrismont@temple.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddev: add @montchr as maintainer
Date: Wed, 25 Sep 2024 18:56:14 +0000
Message-ID: <344503.patch.428d4f06ad0e@nixpkgs.nixlore.dev>
In-Reply-To: <344503@nixpkgs.nixlore.dev>
References: <344503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344503/commits/428d4f06ad0e441cb5f53f495e149846f5328f26
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddev/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
index a32bf3043f34..760ea30ee949 100644
--- a/pkgs/by-name/dd/ddev/package.nix
+++ b/pkgs/by-name/dd/ddev/package.nix
@@ -61,6 +61,9 @@ buildGoModule rec {
     license = licenses.asl20;
     platforms = platforms.unix;
     mainProgram = "ddev";
-    maintainers = with maintainers; [ remyvv ];
+    maintainers = with maintainers; [
+      montchr
+      remyvv
+    ];
   };
 }
