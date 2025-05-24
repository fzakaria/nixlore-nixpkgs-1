From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goto: 2.1.0-unstable-2020-11-15 -> 2.0.0-unstable-2020-11-15
Date: Sat, 24 May 2025 14:26:03 +0000
Message-ID: <410544.patch.7e9ee50484a3@nixpkgs.nixlore.dev>
In-Reply-To: <410544@nixpkgs.nixlore.dev>
References: <410544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410544/commits/7e9ee50484a3160dc922f0cbe399077a2e72bf49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goto/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goto/package.nix b/pkgs/by-name/go/goto/package.nix
index 3a36d160a2cc..67a271dfcb93 100644
--- a/pkgs/by-name/go/goto/package.nix
+++ b/pkgs/by-name/go/goto/package.nix
@@ -10,7 +10,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "goto";
-  version = "2.1.0-unstable-2020-11-15";
+  version = "2.0.0-unstable-2020-11-15";
 
   src = fetchFromGitHub {
     owner = "iridakos";
