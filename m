From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ft2-clone: 2.30 -> 2.31
Date: Sat, 12 Dec 2026 14:22:07 +0000
Message-ID: <601369.patch.aafae4ec59cf@nixpkgs.nixlore.dev>
In-Reply-To: <601369@nixpkgs.nixlore.dev>
References: <601369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601369/commits/aafae4ec59cfeaa8523358bacd88f36f894007c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ft2-clone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ft/ft2-clone/package.nix b/pkgs/by-name/ft/ft2-clone/package.nix
index 119503f2872e..418926a13f4f 100644
--- a/pkgs/by-name/ft/ft2-clone/package.nix
+++ b/pkgs/by-name/ft/ft2-clone/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ft2-clone";
-  version = "2.30";
+  version = "2.31";
 
   src = fetchFromGitHub {
     owner = "8bitbubsy";
     repo = "ft2-clone";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ypUInMvJENgw4/DoX0iG5NczknU1NiQU8agRn6T0xRs=";
+    hash = "sha256-dMSRzFAcWD9asxOALz2bH6z49dVYqWsQKXYiID7WFa4=";
   };
 
   nativeBuildInputs = [ cmake ];
