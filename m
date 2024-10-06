From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] chrony: remove unnecessary dependencies
Date: Sun, 06 Oct 2024 11:11:48 +0000
Message-ID: <346858.patch.0e4581a7b67d@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858/commits/0e4581a7b67d77ba94d7171ba8afba66fb7b0ecb
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrony/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index cf84ba21f9fb..231695be6ebe 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -5,9 +5,6 @@
   pkg-config,
   gnutls,
   libedit,
-  nspr,
-  nss,
-  readline,
   texinfo,
   libcap,
   libseccomp,
@@ -35,9 +32,6 @@ stdenv.mkDerivation rec {
     [
       gnutls
       libedit
-      nspr
-      nss
-      readline
       texinfo
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
