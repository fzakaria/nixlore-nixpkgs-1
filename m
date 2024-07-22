From: "Hentioe" <meow.i5.br@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.128.2 -> 0.129.0
Date: Mon, 22 Jul 2024 09:48:14 +0000
Message-ID: <329116.patch.e1a816e08cbe@nixpkgs.nixlore.dev>
In-Reply-To: <329116@nixpkgs.nixlore.dev>
References: <329116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329116/commits/e1a816e08cbea6945aa0b6bdc97c2414500325a6
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index a0f52ee9b8ef..e78a4d1970e3 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "hugo";
-  version = "0.128.2";
+  version = "0.129.0";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     rev = "refs/tags/v${version}";
-    hash = "sha256-hX+GAHm7bCM9iKvp/OEmrzJQpd0ZbyHIC+DFz1d4Sj0=";
+    hash = "sha256-F76iT6rBloVNCc16VjQa7aoZP5hvcfGzqoVhXG43TGo=";
   };
 
-  vendorHash = "sha256-iNI/5uAYMG+bfndpD17dp1v3rGbFdHnG9oQv/grb/XY=";
+  vendorHash = "sha256-3ILFdQ3B/q5SX0JBlatN41swl0ijMne0AWnGbmcXMDc=";
 
   doCheck = false;
 
