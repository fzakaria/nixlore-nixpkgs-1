From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-sphereland: 0-unstable-2023-11-06 -> 0-unstable-2023-11-07
Date: Sat, 09 Nov 2024 14:53:21 +0000
Message-ID: <354784.patch.b65c12235fc7@nixpkgs.nixlore.dev>
In-Reply-To: <354784@nixpkgs.nixlore.dev>
References: <354784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354784/commits/b65c12235fc70be68f470ed9fdecd321e36d8a13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-sphereland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stardust-xr-sphereland/package.nix b/pkgs/by-name/st/stardust-xr-sphereland/package.nix
index 77ebbac9b487..0ac18891aab2 100644
--- a/pkgs/by-name/st/stardust-xr-sphereland/package.nix
+++ b/pkgs/by-name/st/stardust-xr-sphereland/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "stardust-xr-sphereland";
-  version = "0-unstable-2023-11-06";
+  version = "0-unstable-2023-11-07";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
