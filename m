From: "nix-julia" <nix-julia@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retext: remove unfree dependency
Date: Sun, 30 Jun 2024 23:31:33 +0000
Message-ID: <323677.patch.b15cddee9c4c@nixpkgs.nixlore.dev>
In-Reply-To: <323677@nixpkgs.nixlore.dev>
References: <323677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323677/commits/b15cddee9c4c04768490ca63303d73d10fcfc606
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/retext/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/retext/default.nix b/pkgs/applications/editors/retext/default.nix
index 298f1c2f135e..10e6a04498ab 100644
--- a/pkgs/applications/editors/retext/default.nix
+++ b/pkgs/applications/editors/retext/default.nix
@@ -10,7 +10,7 @@
 , aspellDicts
   # Use `lib.collect lib.isDerivation aspellDicts;` to make all dictionaries
   # available.
-, enchantAspellDicts ? with aspellDicts; [ en en-computers en-science ]
+, enchantAspellDicts ? with aspellDicts; [ en en-computers ]
 }:
 
 python3.pkgs.buildPythonApplication rec {
