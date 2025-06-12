From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlvncc: 0-unstable-2025-04-21 -> 0-unstable-2025-04-20
Date: Thu, 12 Jun 2025 15:48:20 +0000
Message-ID: <416178.patch.c6431176fac1@nixpkgs.nixlore.dev>
In-Reply-To: <416178@nixpkgs.nixlore.dev>
References: <416178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416178/commits/c6431176fac15ee8ff2181b28466549e5f6d5448
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlvncc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
index 197ffc7a98f9..e4d1b1a68315 100644
--- a/pkgs/by-name/wl/wlvncc/package.nix
+++ b/pkgs/by-name/wl/wlvncc/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation {
   pname = "wlvncc";
-  version = "0-unstable-2025-04-21";
+  version = "0-unstable-2025-04-20";
 
   src = fetchFromGitHub {
     owner = "any1";
