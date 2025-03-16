From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keen4: adopt
Date: Sun, 16 Mar 2025 17:26:10 +0000
Message-ID: <390436.patch.367c15cfe838@nixpkgs.nixlore.dev>
In-Reply-To: <390436@nixpkgs.nixlore.dev>
References: <390436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390436/commits/367c15cfe838c899731c0e34208f08f18ed1b385
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keen4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keen4/package.nix b/pkgs/by-name/ke/keen4/package.nix
index bd425205ee7a..05a7ff5c3365 100644
--- a/pkgs/by-name/ke/keen4/package.nix
+++ b/pkgs/by-name/ke/keen4/package.nix
@@ -51,6 +51,6 @@ stdenv.mkDerivation {
   meta = {
     description = "Commander Keen Episode 4: Secret of the Oracle";
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ wolfgangwalther ];
   };
 }
