From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pkgsMusl.odin: mark broken for musl
Date: Wed, 03 Jul 2024 17:21:10 +0000
Message-ID: <324380.patch.bc259d8190be@nixpkgs.nixlore.dev>
In-Reply-To: <324380@nixpkgs.nixlore.dev>
References: <324380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324380/commits/bc259d8190bedce72723f75a516a507cfbfa7ab1
X-GitHub-Login: znaniye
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
