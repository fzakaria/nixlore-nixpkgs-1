From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faudio: change platforms to unix
Date: Thu, 03 Oct 2024 13:51:28 +0000
Message-ID: <346177.patch.ac0a31d8320a@nixpkgs.nixlore.dev>
In-Reply-To: <346177@nixpkgs.nixlore.dev>
References: <346177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346177/commits/ac0a31d8320a577680d857b5b72b4acad80cb84d
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/faudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/faudio/default.nix b/pkgs/development/libraries/faudio/default.nix
index db62a88d7868..1cd4a0a748f6 100644
--- a/pkgs/development/libraries/faudio/default.nix
+++ b/pkgs/development/libraries/faudio/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/FNA-XNA/FAudio";
     changelog = "https://github.com/FNA-XNA/FAudio/releases/tag/${version}";
     license = licenses.zlib;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.marius851000 ];
   };
 }
