From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2025-02-20 -> sioyek3-alpha0-unstable-2025-03-14
Date: Mon, 17 Mar 2025 19:34:37 +0000
Message-ID: <390739.patch.e3699f9826a9@nixpkgs.nixlore.dev>
In-Reply-To: <390739@nixpkgs.nixlore.dev>
References: <390739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390739/commits/e3699f9826a9db3cef8cc2acdc1d45a16a85f167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index fc12436e786f..2ec8597fdd1b 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2025-02-20";
+  version = "sioyek3-alpha0-unstable-2025-03-14";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "a64ad82b2c14e1ef821c13ddf1291ebb6aaafca6";
-    hash = "sha256-aI8GqXAgyh5VkayEQbaXOK+JQKzqVqQs8RO3CdOsgX8=";
+    rev = "b35553a7532cd3380c0496c49d112cc34a354147";
+    hash = "sha256-Fiuxau6UtFvNtOKwBFVZwp25ZYjgoUsgsXAovNTFtt8=";
   };
 
   buildInputs =
