From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] fd: Add matthiasbeyer as maintainer
Date: Fri, 03 Jan 2025 08:27:05 +0000
Message-ID: <370535.patch.ec7571253026@nixpkgs.nixlore.dev>
In-Reply-To: <370535@nixpkgs.nixlore.dev>
References: <370535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370535/commits/ec7571253026a5f2a62d98e8545aa4d54cda2769
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/fd/fd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fd/fd/package.nix b/pkgs/by-name/fd/fd/package.nix
index 9984e3274392..dd055f18f70d 100644
--- a/pkgs/by-name/fd/fd/package.nix
+++ b/pkgs/by-name/fd/fd/package.nix
@@ -69,6 +69,7 @@ rustPlatform.buildRustPackage rec {
       globin
       ma27
       zowoq
+      matthiasbeyer
     ];
     mainProgram = "fd";
   };
