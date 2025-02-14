From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lpcnetfreedv: remove unnecessary rec
Date: Fri, 14 Feb 2025 11:32:16 +0000
Message-ID: <382015.patch.18ad364f55ef@nixpkgs.nixlore.dev>
In-Reply-To: <382015@nixpkgs.nixlore.dev>
References: <382015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382015/commits/18ad364f55eff8f310780e618fa99013246af02b
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpcnetfreedv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lp/lpcnetfreedv/package.nix b/pkgs/by-name/lp/lpcnetfreedv/package.nix
index 50860d1335cd..37d40ebada4e 100644
--- a/pkgs/by-name/lp/lpcnetfreedv/package.nix
+++ b/pkgs/by-name/lp/lpcnetfreedv/package.nix
@@ -14,7 +14,7 @@ let
     sha256 = "sha256-UJRAkkdR/dh/+qVoPuPd3ZN69cgzuRBMzOZdUWFJJsg=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lpcnetfreedv";
   version = "unstable-2022-08-22";
 
