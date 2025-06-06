From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ocamlPackages.mirage-crypto: add @momeemt to maintainers
Date: Fri, 06 Jun 2025 15:08:20 +0000
Message-ID: <414541.patch.f3701fc03d3e@nixpkgs.nixlore.dev>
In-Reply-To: <414541@nixpkgs.nixlore.dev>
References: <414541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414541/commits/f3701fc03d3e6d5a75a423adbb2d30a96c910d58
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mirage-crypto/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mirage-crypto/default.nix b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
index ca10201c4fab..a78531277f65 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
@@ -45,6 +45,9 @@ buildDunePackage rec {
       bsd2 # mirage-crypto-rng-mirage
       mit # mirage-crypto-ec
     ];
-    maintainers = with lib.maintainers; [ sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      momeemt
+    ];
   };
 }
