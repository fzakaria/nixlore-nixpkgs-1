From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revolver: 0.2.4-unstable-2020-09-30 -> 0.2.4
Date: Fri, 09 Aug 2024 22:54:56 +0000
Message-ID: <333550.patch.07aa9d3a31ca@nixpkgs.nixlore.dev>
In-Reply-To: <333550@nixpkgs.nixlore.dev>
References: <333550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333550/commits/07aa9d3a31ca0b308a86921afd9421cbd203dc1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revolver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/revolver/package.nix b/pkgs/by-name/re/revolver/package.nix
index 37eac352fd82..ed4937f5fb2c 100644
--- a/pkgs/by-name/re/revolver/package.nix
+++ b/pkgs/by-name/re/revolver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "revolver";
-  version = "0.2.4-unstable-2020-09-30";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "molovo";
