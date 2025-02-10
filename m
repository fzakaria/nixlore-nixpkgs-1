From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 10 Feb 2025 09:51:10 +0000
Message-ID: <380850.patch.23049888e5fe@nixpkgs.nixlore.dev>
In-Reply-To: <380850@nixpkgs.nixlore.dev>
References: <380850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380850/commits/23049888e5fed306bc125e8ad4fbdaaeb05ae4cb
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 405a69df7fce..f6d62b87eb20 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -13,8 +13,8 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gpclient";
-
   version = "2.4.1";
+
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
