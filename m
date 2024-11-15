From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uncrustify: 0.79.0 -> 0.80.0
Date: Fri, 15 Nov 2024 16:47:59 +0000
Message-ID: <356222.patch.a37415208556@nixpkgs.nixlore.dev>
In-Reply-To: <356222@nixpkgs.nixlore.dev>
References: <356222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356222/commits/a37415208556391b2db327585a8df047201e5ebe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uncrustify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/uncrustify/package.nix b/pkgs/by-name/un/uncrustify/package.nix
index 519580507a6b..f958e1cadfb5 100644
--- a/pkgs/by-name/un/uncrustify/package.nix
+++ b/pkgs/by-name/un/uncrustify/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "uncrustify";
-  version = "0.79.0";
+  version = "0.80.0";
 
   src = fetchFromGitHub {
     owner = "uncrustify";
     repo = "uncrustify";
     rev = "uncrustify-${version}";
-    sha256 = "sha256-M9LfLWpkMoCNrvnmMhFhfJhyOwbnitjpm7LKay1M0dI=";
+    sha256 = "sha256-1W4g9ISMVwmc0efa6loFtyqsHNm0kwR+NVKE8eB/jEA=";
   };
 
   nativeBuildInputs = [ cmake python3 ];
