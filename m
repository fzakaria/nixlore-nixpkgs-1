From: "Marcel" <34819524+MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcm: reflect repo move
Date: Sun, 20 Apr 2025 15:58:30 +0000
Message-ID: <400356.patch.f596e493c1a0@nixpkgs.nixlore.dev>
In-Reply-To: <400356@nixpkgs.nixlore.dev>
References: <400356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400356/commits/f596e493c1a08a4eee3850c795ac3040dfaceb6e
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcm/package.nix b/pkgs/by-name/pc/pcm/package.nix
index 1e2f7cd370ce..ebad295b48c6 100644
--- a/pkgs/by-name/pc/pcm/package.nix
+++ b/pkgs/by-name/pc/pcm/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "202502";
 
   src = fetchFromGitHub {
-    owner = "opcm";
+    owner = "intel";
     repo = "pcm";
     rev = version;
     hash = "sha256-U6V3LX+JlVL9MRFBP3xpYwPQ6Y7pnJ4F/7dpKG3Eyuw=";
