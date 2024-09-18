From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/36] jrl-cmakemodules: set platforms
Date: Wed, 18 Sep 2024 08:11:53 +0000
Message-ID: <342751.patch.720ee922ce08@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/720ee922ce08d2eb84fa3f24b9db3092f4e28aea
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index 8ad3f29eac2e..22c9bafe6425 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -23,5 +23,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/jrl-umi3218/jrl-cmakemodules";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.all;
   };
 }
