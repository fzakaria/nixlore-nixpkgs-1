From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-dlna-browser: remove loveisgrief from maintainers
Date: Wed, 04 Sep 2024 22:02:19 +0000
Message-ID: <339638.patch.5a9dbf9ed384@nixpkgs.nixlore.dev>
In-Reply-To: <339638@nixpkgs.nixlore.dev>
References: <339638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339638/commits/5a9dbf9ed384264ba077ef94892f49d005b3ca78
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LoveIsGrief has requested to be removed from Nixpkgs in #339089.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit 82988f7ed5473fc38872837cbe8ff7f974c1a97e)
---
 pkgs/tools/networking/simple-dlna-browser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
index c59a1e28910a..99fa19d05a5d 100644
--- a/pkgs/tools/networking/simple-dlna-browser/default.nix
+++ b/pkgs/tools/networking/simple-dlna-browser/default.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     '';
     homepage = "https://github.com/javier-lopez/learn/blob/master/sh/tools/simple-dlna-browser";
     license = lib.licenses.fair;
-    maintainers = with lib.maintainers; [ loveisgrief ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
 
