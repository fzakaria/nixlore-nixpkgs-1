From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-v2v: add ocamlPackages.nbd to path
Date: Mon, 28 Apr 2025 12:28:59 +0000
Message-ID: <402529.patch.58b3526d98dd@nixpkgs.nixlore.dev>
In-Reply-To: <402529@nixpkgs.nixlore.dev>
References: <402529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402529/commits/58b3526d98dd644f697aed9fe243c2ba2a4b191c
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virt-v2v/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
index 4d6ce4e63f54..3129e5561b4b 100644
--- a/pkgs/by-name/vi/virt-v2v/package.nix
+++ b/pkgs/by-name/vi/virt-v2v/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
         --prefix PATH : "$out/bin:${
           lib.makeBinPath [
             nbdkit
+            ocamlPackages.nbd
             qemu
           ]
         }"
