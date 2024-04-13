From: "Kimmo Suominen" <kimmo@suominen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcsh: Add suominen to maintainers
Date: Sat, 13 Apr 2024 07:59:38 +0000
Message-ID: <303797.patch.8a3c26b0342e@nixpkgs.nixlore.dev>
In-Reply-To: <303797@nixpkgs.nixlore.dev>
References: <303797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303797/commits/8a3c26b0342e0d18b6743fff466bb92f632d5d57
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcsh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcsh/package.nix b/pkgs/by-name/tc/tcsh/package.nix
index abc58430f2e6..f254fed78080 100644
--- a/pkgs/by-name/tc/tcsh/package.nix
+++ b/pkgs/by-name/tc/tcsh/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       - job control
     '';
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    maintainers = with lib.maintainers; [ AndersonTorres suominen ];
     platforms = lib.platforms.unix;
   };
 })
