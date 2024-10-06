From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cargo-hakari: add maintainer nartsiss
Date: Sun, 06 Oct 2024 20:36:46 +0000
Message-ID: <346942.patch.cb944a2fae66@nixpkgs.nixlore.dev>
In-Reply-To: <346942@nixpkgs.nixlore.dev>
References: <346942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346942/commits/cb944a2fae660ebe2c08238e6607c7798a75f100
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-hakari/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cargo-hakari/package.nix b/pkgs/by-name/ca/cargo-hakari/package.nix
index cfdf5d6e65a3..ba5c2e999776 100644
--- a/pkgs/by-name/ca/cargo-hakari/package.nix
+++ b/pkgs/by-name/ca/cargo-hakari/package.nix
@@ -43,6 +43,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       figsoda
       macalinao
+      nartsiss
     ];
   };
 }
