From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wxSVG: normalize pname
Date: Sat, 04 Jan 2025 18:39:28 +0000
Message-ID: <370933.patch.2ae1a4a099b4@nixpkgs.nixlore.dev>
In-Reply-To: <370933@nixpkgs.nixlore.dev>
References: <370933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370933/commits/2ae1a4a099b48cb99abcd0562e742dc51e6b4b4f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxSVG/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wx/wxSVG/package.nix b/pkgs/by-name/wx/wxSVG/package.nix
index 207a3a3f704e..6015d81cfb09 100644
--- a/pkgs/by-name/wx/wxSVG/package.nix
+++ b/pkgs/by-name/wx/wxSVG/package.nix
@@ -12,7 +12,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "wxSVG";
+  pname = "wxsvg";
   version = "1.5.25";
 
   src = fetchurl {
