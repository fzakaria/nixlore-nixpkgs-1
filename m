From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] chsrc: avoid using finalAttrs.pname
Date: Thu, 06 Mar 2025 20:52:04 +0000
Message-ID: <387725.patch.07fad50b2acb@nixpkgs.nixlore.dev>
In-Reply-To: <387725@nixpkgs.nixlore.dev>
References: <387725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387725/commits/07fad50b2acbca273a70603773201d982d96b03c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chsrc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chsrc/package.nix b/pkgs/by-name/ch/chsrc/package.nix
index d59c2823ee20..571e6302d03a 100644
--- a/pkgs/by-name/ch/chsrc/package.nix
+++ b/pkgs/by-name/ch/chsrc/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "RubyMetric";
-    repo = finalAttrs.pname;
+    repo = "chsrc";
     rev = "v${finalAttrs.version}";
     hash = "sha256-MwT6SuDisJ2ynxlOqAUA8WjhrTeUcyoAMArehnby8Yw=";
   };
