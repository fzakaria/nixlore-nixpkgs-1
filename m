From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] pkgsMusl.odin: mark broken for musl
Date: Wed, 03 Jul 2024 13:14:23 +0000
Message-ID: <324337.patch.d255db3fffde@nixpkgs.nixlore.dev>
In-Reply-To: <324337@nixpkgs.nixlore.dev>
References: <324337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324337/commits/d255db3fffde42e5937644d742ffec60060b122a
X-GitHub-Login: arielhernandezmusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/odin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
index 41a70a73039a..0cf308987bbd 100644
--- a/pkgs/development/compilers/odin/default.nix
+++ b/pkgs/development/compilers/odin/default.nix
@@ -93,5 +93,6 @@ stdenv.mkDerivation rec {
       znaniye
     ];
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isMusl;
   };
 }
