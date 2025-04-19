From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strip-ansi: 0.1.0-unstable-2024-09-01 -> 0.1.0
Date: Sat, 19 Apr 2025 11:17:03 +0000
Message-ID: <400047.patch.db617dfff199@nixpkgs.nixlore.dev>
In-Reply-To: <400047@nixpkgs.nixlore.dev>
References: <400047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400047/commits/db617dfff199d16c4077283d1b99ff154c793d1f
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
