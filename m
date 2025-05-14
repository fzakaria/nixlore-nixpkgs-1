From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goto: 2.1.0-unstable-2020-11-15 -> 2.0.0-unstable-2020-11-15
Date: Wed, 14 May 2025 06:01:22 +0000
Message-ID: <406944.patch.9273d68f6959@nixpkgs.nixlore.dev>
In-Reply-To: <406944@nixpkgs.nixlore.dev>
References: <406944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406944/commits/9273d68f6959bbdf580b9ae20ff140819639ec00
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
