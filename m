From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] equicord: 1.10.4 -> 1.10.6
Date: Sun, 10 Nov 2024 23:46:18 +0000
Message-ID: <355096.patch.2798495032fc@nixpkgs.nixlore.dev>
In-Reply-To: <355096@nixpkgs.nixlore.dev>
References: <355096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355096/commits/2798495032fc43b8cca832e93795772645ba6e91
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equicord/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
index 1e1772934fb0..7e5d7c1d5f4c 100644
--- a/pkgs/by-name/eq/equicord/package.nix
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "equicord";
-  version = "1.10.4"; # from package.json
+  version = "1.10.6"; # from package.json
 
   src = fetchFromGitHub {
     owner = "Equicord";
