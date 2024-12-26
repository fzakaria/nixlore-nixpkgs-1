From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.owl: re-enable tests
Date: Thu, 26 Dec 2024 20:43:03 +0000
Message-ID: <368409.patch.eb03a25d8eac@nixpkgs.nixlore.dev>
In-Reply-To: <368409@nixpkgs.nixlore.dev>
References: <368409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368409/commits/eb03a25d8eac2f9192a246ace9f86a0804ed8c44
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/owl/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/owl/default.nix b/pkgs/development/ocaml-modules/owl/default.nix
index 5826a1ba39b8..720bb6fb5df6 100644
--- a/pkgs/development/ocaml-modules/owl/default.nix
+++ b/pkgs/development/ocaml-modules/owl/default.nix
@@ -26,7 +26,5 @@ buildDunePackage rec {
     npy
   ];
 
-  doCheck = false;
-  # Tests fail with Clang: https://github.com/owlbarn/owl/issues/462
-  # and with GCC 13: https://github.com/owlbarn/owl/issues/653
+  doCheck = true;
 }
