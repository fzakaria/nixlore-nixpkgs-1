From: "Hadrian Lau" <118540129+udontur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update pkgs/by-name/os/ossdmk/package.nix
Date: Mon, 21 Apr 2025 09:22:07 +0000
Message-ID: <400495.patch.a43810dc232a@nixpkgs.nixlore.dev>
In-Reply-To: <400495@nixpkgs.nixlore.dev>
References: <400495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400495/commits/a43810dc232ada4e7f4ab7d1059aeaa4b22ad1e3
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/os/ossdmk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/ossdmk/package.nix b/pkgs/by-name/os/ossdmk/package.nix
index cd649bc526e8..18b084f804ba 100644
--- a/pkgs/by-name/os/ossdmk/package.nix
+++ b/pkgs/by-name/os/ossdmk/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "udontur";
     repo = "ossdmk";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-QF3VJHxkw4K4BjpaL0+OA02cU9mSpLQkI70kBgxkGH0=";
   };
 
