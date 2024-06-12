From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ocamlPackages.torch: mark as broken
Date: Wed, 12 Jun 2024 09:34:59 +0000
Message-ID: <319289.patch.8435f9fbe13f@nixpkgs.nixlore.dev>
In-Reply-To: <319289@nixpkgs.nixlore.dev>
References: <319289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319289/commits/8435f9fbe13fa74f36f45928f08d021c5268c68a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 70259624fb9acb93d4baaf7339c2e65f1e5a6818)
---
 pkgs/development/ocaml-modules/torch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/torch/default.nix b/pkgs/development/ocaml-modules/torch/default.nix
index 5acef0f2a72c..f24a4fe96819 100644
--- a/pkgs/development/ocaml-modules/torch/default.nix
+++ b/pkgs/development/ocaml-modules/torch/default.nix
@@ -64,5 +64,6 @@ buildDunePackage rec {
     description = "Ocaml bindings to Pytorch";
     maintainers = [ maintainers.bcdarwin ];
     license = licenses.asl20;
+    broken = true; # Not compatible with libtorch ≥ 2.3.0
   };
 }
