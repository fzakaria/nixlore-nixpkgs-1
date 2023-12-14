From: "Lainera" <20408456+Lainera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump RA
Date: Thu, 14 Dec 2023 19:33:16 +0000
Message-ID: <274283.patch.9b6f326fe0b8@nixpkgs.nixlore.dev>
In-Reply-To: <274283@nixpkgs.nixlore.dev>
References: <274283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274283/commits/9b6f326fe0b84d427c6475bb7d927a47d1d85d6a
X-GitHub-Login: Lainera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rust-analyzer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
index b159e014978e..27bbffd96688 100644
--- a/pkgs/development/tools/rust/rust-analyzer/default.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/default.nix
@@ -13,14 +13,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rust-analyzer-unwrapped";
-  version = "2023-11-13";
-  cargoSha256 = "sha256-Nrq8si+myWLmhaJrvxK+Ki599A5VddNcCd5kQZWTnNs=";
+  version = "35e2f13b5c62f62f33185eb7d335e741d3e1645b";
+  cargoSha256 = "sha256-FYF44dWpfffw4e5iVPNFfb5TfFVYpa71+ghItHyvIzk=";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rust-analyzer";
     rev = version;
-    sha256 = "sha256-gjMqmlCvLVlptL35HHvALrOKrFyxjg5hryXbbpVyoeY=";
+    sha256 = "sha256-QCe+8nM09BCT52fFLTWMEyeEUZm0WlEW40NI2uVo7I8=";
   };
 
   cargoBuildFlags = [ "--bin" "rust-analyzer" "--bin" "rust-analyzer-proc-macro-srv" ];
