From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] passh: Update gpl3 license from nixpkgs-hammering
Date: Mon, 02 Jun 2025 16:03:48 +0000
Message-ID: <413279.patch.c23d05cc867d@nixpkgs.nixlore.dev>
In-Reply-To: <413279@nixpkgs.nixlore.dev>
References: <413279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413279/commits/c23d05cc867dd05d2aaa181c8ff08f9bbd9e5016
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/passh/package.nix b/pkgs/by-name/pa/passh/package.nix
index 1d91a2258d1d..a2e8b0a8d58b 100644
--- a/pkgs/by-name/pa/passh/package.nix
+++ b/pkgs/by-name/pa/passh/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://github.com/clarkwang/passh";
     description = "Sshpass alternative for non-interactive ssh auth";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.lovesegfault ];
     mainProgram = "passh";
     platforms = lib.platforms.unix;
