From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] readline70: adopt
Date: Fri, 11 Dec 2026 20:25:04 +0000
Message-ID: <601012.patch.9f3ad2b13283@nixpkgs.nixlore.dev>
In-Reply-To: <601012@nixpkgs.nixlore.dev>
References: <601012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601012/commits/9f3ad2b13283f905a345bc71ddbfc1839b2b0e34
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211202504.6tPnTqt-GwCtF-eXVviiV38kL5Mjmvn3-GwOh9VXX0I@z>

---
 pkgs/development/libraries/readline/7.0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/readline/7.0.nix b/pkgs/development/libraries/readline/7.0.nix
index b6e35e42cc4e..28e3ee6234aa 100644
--- a/pkgs/development/libraries/readline/7.0.nix
+++ b/pkgs/development/libraries/readline/7.0.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     license = lib.licenses.gpl3Plus;
 
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.aleksi ];
 
     platforms = lib.platforms.unix;
     branch = "7.0";
