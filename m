From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrupter: 1.0-unstable-2023-01-11 -> 1.0
Date: Sun, 07 Jan 2024 09:46:47 +0000
Message-ID: <279328.patch.0826211f1010@nixpkgs.nixlore.dev>
In-Reply-To: <279328@nixpkgs.nixlore.dev>
References: <279328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279328/commits/0826211f10101b9a61424b7f609938ea42de4a9a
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
