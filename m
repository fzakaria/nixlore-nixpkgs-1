From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] cargo-edit: Add matthiasbeyer as maintainer
Date: Fri, 03 Jan 2025 08:26:50 +0000
Message-ID: <370535.patch.62f275380c15@nixpkgs.nixlore.dev>
In-Reply-To: <370535@nixpkgs.nixlore.dev>
References: <370535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370535/commits/62f275380c15d15cc290b390bab0b94365c824db
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/development/tools/rust/cargo-edit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/rust/cargo-edit/default.nix b/pkgs/development/tools/rust/cargo-edit/default.nix
index f97543a88bc5..7b52294da6e7 100644
--- a/pkgs/development/tools/rust/cargo-edit/default.nix
+++ b/pkgs/development/tools/rust/cargo-edit/default.nix
@@ -49,6 +49,7 @@ rustPlatform.buildRustPackage rec {
       gerschtli
       jb55
       killercup
+      matthiasbeyer
     ];
   };
 }
