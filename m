From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ppp: add PAM support
Date: Fri, 20 Dec 2024 21:55:29 +0000
Message-ID: <366940.patch.cb5e5e3ca3ab@nixpkgs.nixlore.dev>
In-Reply-To: <366940@nixpkgs.nixlore.dev>
References: <366940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366940/commits/cb5e5e3ca3abbe31fca50b4aca6855acd1b93b3f
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index cb2452bff04c..2316092ccfbc 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -5,6 +5,7 @@
   lib,
   libpcap,
   libxcrypt,
+  linux-pam,
   nixosTests,
   openssl,
   pkg-config,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     bash
     libpcap
     libxcrypt
+    linux-pam
     openssl
     systemdMinimal
   ];
