From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lpcnetfreedv: unstable-2022-08-22 -> 0.5-unstable-2025-01-19
Date: Fri, 14 Feb 2025 11:32:18 +0000
Message-ID: <382015.patch.7e8cf0e3fdaf@nixpkgs.nixlore.dev>
In-Reply-To: <382015@nixpkgs.nixlore.dev>
References: <382015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382015/commits/7e8cf0e3fdaf4fdd49cbcbf1742e1c96e8c0d53a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpcnetfreedv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lp/lpcnetfreedv/package.nix b/pkgs/by-name/lp/lpcnetfreedv/package.nix
index a4c37279f2ee..3a6ed87b37da 100644
--- a/pkgs/by-name/lp/lpcnetfreedv/package.nix
+++ b/pkgs/by-name/lp/lpcnetfreedv/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "lpcnetfreedv";
-  version = "unstable-2022-08-22";
+  version = "0.5-unstable-2025-01-19";
 
   src = fetchFromGitHub {
     owner = "drowe67";
     repo = "LPCNet";
-    rev = "67a6eb74d0c07faddcdce199856862cc45779d25";
-    sha256 = "sha256-eHYZoDgoZBuuLvQn9X7H/zmK5onOAniOgY1/8RVn8gk=";
+    rev = "c8e51ac5e2fe674849cb53e7da44689b572cc246";
+    sha256 = "sha256-0Knoym+deTuFAyJrrD55MijVh6DlhJp3lss66BJUHiA=";
   };
 
   nativeBuildInputs = [ cmake ];
