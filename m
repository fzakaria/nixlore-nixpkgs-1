From: "Markus Scherer" <markus.f.scherer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] souffle: add markusscherer as maintainer
Date: Tue, 16 Jul 2024 10:26:26 +0000
Message-ID: <327617.patch.a3843ad030f1@nixpkgs.nixlore.dev>
In-Reply-To: <327617@nixpkgs.nixlore.dev>
References: <327617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327617/commits/a3843ad030f1141aac25ed2848b4d83b34273fb5
X-GitHub-Login: markusscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/souffle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
index dd6c11120e4d..b1ba785ab8d3 100644
--- a/pkgs/development/compilers/souffle/default.nix
+++ b/pkgs/development/compilers/souffle/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     description = "Translator of declarative Datalog programs into the C++ language";
     homepage    = "https://souffle-lang.github.io/";
     platforms   = platforms.unix;
-    maintainers = with maintainers; [ thoughtpolice copumpkin wchresta ];
+    maintainers = with maintainers; [ thoughtpolice copumpkin wchresta markusscherer ];
     license     = licenses.upl;
   };
 }
