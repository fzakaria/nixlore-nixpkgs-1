From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strip-ansi: 0.1.0-unstable-2024-09-01 -> 0.1.0
Date: Sun, 30 Mar 2025 09:17:46 +0000
Message-ID: <394556.patch.937bf3b07bf9@nixpkgs.nixlore.dev>
In-Reply-To: <394556@nixpkgs.nixlore.dev>
References: <394556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394556/commits/937bf3b07bf946daa8aa8c91435d1fd2625d08fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strip-ansi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/strip-ansi/package.nix b/pkgs/by-name/st/strip-ansi/package.nix
index 466046295c80..c588a94e4d16 100644
--- a/pkgs/by-name/st/strip-ansi/package.nix
+++ b/pkgs/by-name/st/strip-ansi/package.nix
@@ -13,7 +13,7 @@ let
 in
 rustPlatform.buildRustPackage {
   pname = "strip-ansi";
-  version = "0.1.0-unstable-2024-09-01";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "KSXGitHub";
