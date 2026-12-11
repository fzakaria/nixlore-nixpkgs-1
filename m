From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] innoextract: enable GOG support by default
Date: Fri, 11 Dec 2026 17:03:03 +0000
Message-ID: <600909.patch.1e0e733f13b1@nixpkgs.nixlore.dev>
In-Reply-To: <600909@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909/commits/1e0e733f13b1b706cbeaa5339960d74f55a903cf
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/innoextract/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index b1e2e188f29d..cbaa25aceb97 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -10,7 +10,7 @@
   unar,
   versionCheckHook,
   xz,
-  withGog ? false,
+  withGog ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
