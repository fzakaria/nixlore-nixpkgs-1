From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amneziawg-tools: 1.0.20241018 -> 1.0.20250706
Date: Fri, 11 Jul 2025 07:03:29 +0000
Message-ID: <424240.patch.3c25db6a7cbc@nixpkgs.nixlore.dev>
In-Reply-To: <424240@nixpkgs.nixlore.dev>
References: <424240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424240/commits/3c25db6a7cbc09020b8a6da9b6046d462a353d09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amneziawg-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amneziawg-tools/package.nix b/pkgs/by-name/am/amneziawg-tools/package.nix
index df1d7f2e6bcd..bd6b49e9fd20 100644
--- a/pkgs/by-name/am/amneziawg-tools/package.nix
+++ b/pkgs/by-name/am/amneziawg-tools/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amneziawg-tools";
-  version = "1.0.20241018";
+  version = "1.0.20250706";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
