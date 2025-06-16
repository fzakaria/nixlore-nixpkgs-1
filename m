From: "Yann Hamdaoui" <yann.hamdaoui@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nickel: add yannham to maintainers
Date: Mon, 16 Jun 2025 13:01:19 +0000
Message-ID: <417245.patch.c7082db884a5@nixpkgs.nixlore.dev>
In-Reply-To: <417245@nixpkgs.nixlore.dev>
References: <417245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417245/commits/c7082db884a50d425c1c07bf871fef6a07a12d87
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nickel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 5435356e206e..c60a028d5388 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -99,6 +99,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       felschr
       matthiasbeyer
+      yannham
     ];
     mainProgram = "nickel";
   };
