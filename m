From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strip-ansi: 0.1.0-unstable-2024-09-01 -> 0.1.0
Date: Thu, 10 Apr 2025 02:49:45 +0000
Message-ID: <397567.patch.6000392c62ec@nixpkgs.nixlore.dev>
In-Reply-To: <397567@nixpkgs.nixlore.dev>
References: <397567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397567/commits/6000392c62ec04dbf8bfd0467a1fa50a9621cc36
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
