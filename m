From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rpiboot: add stv0g as maintainer
Date: Thu, 24 Oct 2024 18:16:16 +0000
Message-ID: <350985.patch.108e1f1eff15@nixpkgs.nixlore.dev>
In-Reply-To: <350985@nixpkgs.nixlore.dev>
References: <350985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350985/commits/108e1f1eff15815ed91e6eacb704a68d67db8da6
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpiboot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
index 90c49b051be3..424132d6361a 100644
--- a/pkgs/by-name/rp/rpiboot/package.nix
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       cartr
       flokli
+      stv0g
     ];
     platforms = [
       "aarch64-linux"
