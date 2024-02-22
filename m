From: "lolbinarycat" <dogedoge61+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chadwm: fix formatting
Date: Thu, 22 Feb 2024 01:18:16 +0000
Message-ID: <290526.patch.435972caf8b4@nixpkgs.nixlore.dev>
In-Reply-To: <290526@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526/commits/435972caf8b4a1fe1df575227e80de0c48b4c60e
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
---
 pkgs/by-name/ch/chadwm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chadwm/package.nix b/pkgs/by-name/ch/chadwm/package.nix
index 1c68f4bcb369..7454ddbd17a8 100644
--- a/pkgs/by-name/ch/chadwm/package.nix
+++ b/pkgs/by-name/ch/chadwm/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   makeFlags = [ "PREFIX=$(out)" ];
   preBuild = "cd chadwm";
 
-    meta = with lib; {
+  meta = with lib; {
     homepage = "https://github.com/siduck/chadwm";
     description = "Dwm fork that is amazingly efficient";
     license = licenses.mit;
