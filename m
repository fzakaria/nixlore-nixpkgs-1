From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earbuds: 0.1.9-unstable-2024-06-28 -> 0.1.9
Date: Sun, 29 Dec 2024 11:51:59 +0000
Message-ID: <369090.patch.3826deeca93a@nixpkgs.nixlore.dev>
In-Reply-To: <369090@nixpkgs.nixlore.dev>
References: <369090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369090/commits/3826deeca93afeaf86c6d6a6e7b8923fc5bb9a93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/earbuds/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
index bbb2ff1cff11..285136571080 100644
--- a/pkgs/by-name/ea/earbuds/package.nix
+++ b/pkgs/by-name/ea/earbuds/package.nix
@@ -12,7 +12,7 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "earbuds";
-  version = "0.1.9-unstable-2024-06-28";
+  version = "0.1.9";
 
   src = fetchFromGitHub {
     owner = "JojiiOfficial";
