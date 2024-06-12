From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libopus: adopt
Date: Wed, 12 Jun 2024 00:23:42 +0000
Message-ID: <319174.patch.9beb441b1542@nixpkgs.nixlore.dev>
In-Reply-To: <319174@nixpkgs.nixlore.dev>
References: <319174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319174/commits/9beb441b1542a997cacf77a724cfc137d846d9b3
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libopus/package.nix b/pkgs/by-name/li/libopus/package.nix
index dc199538671c..8525de7a4bdd 100644
--- a/pkgs/by-name/li/libopus/package.nix
+++ b/pkgs/by-name/li/libopus/package.nix
@@ -78,6 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.xiph.org/xiph/opus/-/releases/v${finalAttrs.version}";
     license = licenses.bsd3;
     platforms = platforms.all;
-    maintainers = [ ];
+    maintainers = with maintainers; [ getchoo ];
   };
 })
