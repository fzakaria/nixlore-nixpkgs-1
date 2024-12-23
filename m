From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdvlk: 2024.Q4.2 -> 2024.Q4.3
Date: Mon, 23 Dec 2024 15:29:40 +0000
Message-ID: <367670.patch.076c7e63c8de@nixpkgs.nixlore.dev>
In-Reply-To: <367670@nixpkgs.nixlore.dev>
References: <367670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367670/commits/076c7e63c8de4822c8ac94c16f0f02b39290fdd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amdvlk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amdvlk/package.nix b/pkgs/by-name/am/amdvlk/package.nix
index f002e8450277..aef19d735f97 100644
--- a/pkgs/by-name/am/amdvlk/package.nix
+++ b/pkgs/by-name/am/amdvlk/package.nix
@@ -27,7 +27,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdvlk";
-  version = "2024.Q4.2";
+  version = "2024.Q4.3";
 
   src = fetchRepoProject {
     name = "amdvlk-src";
