From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] glow-lang: mark broken, doesn't build since 2023-10-13
Date: Sun, 17 Nov 2024 22:07:06 +0000
Message-ID: <356820.patch.e11db000c5f0@nixpkgs.nixlore.dev>
In-Reply-To: <356820@nixpkgs.nixlore.dev>
References: <356820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356820/commits/e11db000c5f0a857e9dd637e6fcb7a7618d9536a
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gerbil/glow-lang.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gerbil/glow-lang.nix b/pkgs/development/compilers/gerbil/glow-lang.nix
index 12b1fd75d3ee..055421503cd0 100644
--- a/pkgs/development/compilers/gerbil/glow-lang.nix
+++ b/pkgs/development/compilers/gerbil/glow-lang.nix
@@ -52,5 +52,6 @@ rec {
     license     = licenses.asl20;
     platforms   = platforms.unix;
     maintainers = with maintainers; [ fare ];
+    broken      = true; # Broken for all platforms since 2023-10-13
   };
 }
