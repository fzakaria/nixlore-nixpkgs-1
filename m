From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byedpi: 0.14.1 -> 0.15
Date: Tue, 29 Oct 2024 21:48:31 +0000
Message-ID: <352206.patch.fb64cad3c958@nixpkgs.nixlore.dev>
In-Reply-To: <352206@nixpkgs.nixlore.dev>
References: <352206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352206/commits/fb64cad3c9589e6b1139a9cf18aca6425cfd5bf4
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/by/byedpi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/by/byedpi/package.nix b/pkgs/by-name/by/byedpi/package.nix
index bf8a27e8e2d3..9be662becdd7 100644
--- a/pkgs/by-name/by/byedpi/package.nix
+++ b/pkgs/by-name/by/byedpi/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "byedpi";
-  version = "0.14.1";
+  version = "0.15";
 
   src = fetchFromGitHub {
     owner = "hufrea";
     repo = "byedpi";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-JdL+3ETNxaEtOLUhgLSABL9C8w/EM4Ay37OXU5jLCFA=";
+    hash = "sha256-jsQFfIvWvpJRBewUSS5bhDGocfPTvtG6LiejUxdqk28=";
   };
 
   installPhase = ''
