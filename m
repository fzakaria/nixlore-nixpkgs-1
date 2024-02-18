From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] filebrowser: drop nielsegberts from maintainers
Date: Sun, 18 Feb 2024 13:08:49 +0000
Message-ID: <289750.patch.a101a33444fb@nixpkgs.nixlore.dev>
In-Reply-To: <289750@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750/commits/a101a33444fbeee022bbd035870f74f633245efb
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package hasn't been updated in ~1.5 years and the maintainer does
not seem to respond.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 maintainers/maintainer-list.nix                      | 6 ------
 pkgs/applications/networking/filebrowser/default.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a26b96ce3ea0..d24166d2a504 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14394,12 +14394,6 @@
       fingerprint = "E576 BFB2 CF6E B13D F571  33B9 E315 A758 4613 1564";
     }];
   };
-  nielsegberts = {
-    email = "nix@nielsegberts.nl";
-    github = "nielsegberts";
-    githubId = 368712;
-    name = "Niels Egberts";
-  };
   nigelgbanks = {
     name = "Nigel Banks";
     email = "nigel.g.banks@gmail.com";
diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
index f652273fd4d9..d778b2e7915e 100644
--- a/pkgs/applications/networking/filebrowser/default.nix
+++ b/pkgs/applications/networking/filebrowser/default.nix
@@ -49,7 +49,7 @@ buildGoModule rec {
     description = "Filebrowser is a web application for managing files and directories";
     homepage = "https://filebrowser.org";
     license = licenses.asl20;
-    maintainers = with maintainers; [ nielsegberts christoph-heiss ];
+    maintainers = with maintainers; [ christoph-heiss ];
     mainProgram = "filebrowser";
   };
 }
