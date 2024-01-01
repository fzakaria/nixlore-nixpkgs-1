From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrupter: 1.0-unstable-2023-01-11 -> 1.0
Date: Mon, 01 Jan 2024 18:06:22 +0000
Message-ID: <278110.patch.6c06e554d0b7@nixpkgs.nixlore.dev>
In-Reply-To: <278110@nixpkgs.nixlore.dev>
References: <278110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278110/commits/6c06e554d0b7ad6cab3274b4e3deb94bb0cc40b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrupter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/corrupter/package.nix b/pkgs/by-name/co/corrupter/package.nix
index 9e6f33902356..536fc73eea95 100644
--- a/pkgs/by-name/co/corrupter/package.nix
+++ b/pkgs/by-name/co/corrupter/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "corrupter";
-  version = "1.0-unstable-2023-01-11";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "r00tman";
