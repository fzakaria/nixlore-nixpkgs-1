From: "secufoe" <135814375+secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frr: fix cross compilation
Date: Wed, 09 Apr 2025 08:33:49 +0000
Message-ID: <397307.patch.676d47f9fc41@nixpkgs.nixlore.dev>
In-Reply-To: <397307@nixpkgs.nixlore.dev>
References: <397307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397307/commits/676d47f9fc41f23b8be94f6d768db1b81823a66e
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
index 8b7376d06b9f..757b8d270877 100644
--- a/pkgs/by-name/fr/frr/package.nix
+++ b/pkgs/by-name/fr/frr/package.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
       openssl
       pam
       pcre2
+      protobufc
       python3
       readline
       rtrlib
