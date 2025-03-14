From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma-frontends.admin-fe: unstable-2024-04-27 -> 2.3.0-2-unstable-2024-04-27
Date: Fri, 14 Mar 2025 03:35:15 +0000
Message-ID: <389718.patch.2235415c13d5@nixpkgs.nixlore.dev>
In-Reply-To: <389718@nixpkgs.nixlore.dev>
References: <389718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389718/commits/2235415c13d5a3595876c0a21903463cb01dc438
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/akkoma/admin-fe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/akkoma/admin-fe/default.nix b/pkgs/servers/akkoma/admin-fe/default.nix
index 7faac39ee53e..9bfbd2295f16 100644
--- a/pkgs/servers/akkoma/admin-fe/default.nix
+++ b/pkgs/servers/akkoma/admin-fe/default.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "admin-fe";
-  version = "unstable-2024-04-27";
+  version = "2.3.0-2-unstable-2024-04-27";
 
   src = fetchFromGitea {
     domain = "akkoma.dev";
