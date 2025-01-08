From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earbuds: 0.1.9-unstable-2024-06-28 -> 0.1.9
Date: Wed, 08 Jan 2025 11:16:40 +0000
Message-ID: <372100.patch.52e4b92249e8@nixpkgs.nixlore.dev>
In-Reply-To: <372100@nixpkgs.nixlore.dev>
References: <372100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372100/commits/52e4b92249e8c3a0dda0c4dd55ca0fa273b48f24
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
