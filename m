From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] grip: update homepage
Date: Sat, 22 Mar 2025 13:09:02 +0000
Message-ID: <392090.patch.013913f3efc4@nixpkgs.nixlore.dev>
In-Reply-To: <392090@nixpkgs.nixlore.dev>
References: <392090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392090/commits/013913f3efc48c45d1d1aa4d634f0446b88b2cc1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grip/package.nix b/pkgs/by-name/gr/grip/package.nix
index eb11b33b668e..ffce916f7a0d 100644
--- a/pkgs/by-name/gr/grip/package.nix
+++ b/pkgs/by-name/gr/grip/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "GTK-based audio CD player/ripper";
-    homepage = "http://nostatic.org/grip";
+    homepage = "https://sourceforge.net/projects/grip/";
     license = lib.licenses.gpl2Plus;
 
     maintainers = with lib.maintainers; [ marcweber ];
