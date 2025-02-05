From: "Aran Wilkinson" <aran3001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update tailwindcss to v4.0.3
Date: Wed, 05 Feb 2025 16:37:38 +0000
Message-ID: <379655.patch.58ade3fbbd00@nixpkgs.nixlore.dev>
In-Reply-To: <379655@nixpkgs.nixlore.dev>
References: <379655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379655/commits/58ade3fbbd00d1b1ee9274da6ed5850342f2fc7e
X-GitHub-Login: aranw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tailwindcss/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/tailwindcss/default.nix b/pkgs/development/tools/tailwindcss/default.nix
index 51e52e1a49b4..5864292de2a7 100644
--- a/pkgs/development/tools/tailwindcss/default.nix
+++ b/pkgs/development/tools/tailwindcss/default.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "tailwindcss";
-  version = "3.4.17";
+  version = "4.0.3";
 
   src = fetchurl {
     url = "https://github.com/tailwindlabs/tailwindcss/releases/download/v${version}/tailwindcss-${plat}";
