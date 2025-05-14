From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nqp: fix description
Date: Wed, 14 May 2025 08:48:12 +0000
Message-ID: <406978.patch.40dee9f7406f@nixpkgs.nixlore.dev>
In-Reply-To: <406978@nixpkgs.nixlore.dev>
References: <406978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406978/commits/40dee9f7406fadb999c20615b99bc84067f9c451
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/nqp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/rakudo/nqp.nix b/pkgs/development/interpreters/rakudo/nqp.nix
index 672a05265a1a..5c60d567d75d 100644
--- a/pkgs/development/interpreters/rakudo/nqp.nix
+++ b/pkgs/development/interpreters/rakudo/nqp.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   meta = {
-    description = "Not Quite Perl -- a lightweight Raku-like environment for virtual machines";
+    description = "Lightweight Raku-like environment for virtual machines";
     homepage = "https://github.com/Raku/nqp";
     license = lib.licenses.artistic2;
     platforms = lib.platforms.unix;
