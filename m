From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] clean: mark as broken
Date: Wed, 21 May 2025 16:47:44 +0000
Message-ID: <409481.patch.76aa65043b35@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/76aa65043b35b97819354189968eb647f5ade480
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clean/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clean/package.nix b/pkgs/by-name/cl/clean/package.nix
index 603c753cac60..335183939e54 100644
--- a/pkgs/by-name/cl/clean/package.nix
+++ b/pkgs/by-name/cl/clean/package.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation {
       and generic functions.
     '';
 
+    broken = true;
     homepage = "http://wiki.clean.cs.ru.nl/Clean";
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.erin ];
