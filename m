From: "Hraban" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sbcl: fix comment s/zlib/zstd
Date: Sat, 02 Mar 2024 01:19:10 +0000
Message-ID: <292691.patch.3349c41fe4a7@nixpkgs.nixlore.dev>
In-Reply-To: <292691@nixpkgs.nixlore.dev>
References: <292691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292691/commits/3349c41fe4a7c37f7d2fc25f5add96c3fb3ff648
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: 7c6f434c <7c6f434c@mail.ru>
---
 pkgs/development/compilers/sbcl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 0262584c3e37..78b3ed07602b 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (self: rec {
     # Declare at the point of actual use in case the caller wants to override
     # buildInputs to sidestep this.
     assert lib.assertMsg (!purgeNixReferences) ''
-      Cannot enable coreCompression when purging Nix references, because compression requires linking in zlib
+      Cannot enable coreCompression when purging Nix references, because compression requires linking in zstd
     '';
     [ zstd ]
   );
