From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revolver: 0.2.4-unstable-2020-09-30 -> 0.2.3
Date: Fri, 16 Aug 2024 11:21:29 +0000
Message-ID: <335087.patch.662bc2851642@nixpkgs.nixlore.dev>
In-Reply-To: <335087@nixpkgs.nixlore.dev>
References: <335087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335087/commits/662bc2851642e3c52fa711554fdc6c7a36e7e38d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revolver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/revolver/package.nix b/pkgs/by-name/re/revolver/package.nix
index 37eac352fd82..0c2b3494a87b 100644
--- a/pkgs/by-name/re/revolver/package.nix
+++ b/pkgs/by-name/re/revolver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "revolver";
-  version = "0.2.4-unstable-2020-09-30";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "molovo";
