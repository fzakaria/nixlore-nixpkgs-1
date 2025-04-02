From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hypre: fix pname
Date: Wed, 02 Apr 2025 20:22:58 +0000
Message-ID: <395587.patch.bc333b3174c9@nixpkgs.nixlore.dev>
In-Reply-To: <395587@nixpkgs.nixlore.dev>
References: <395587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395587/commits/bc333b3174c91990062b97d3c3097d53f6b064b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypre/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hypre/package.nix b/pkgs/by-name/hy/hypre/package.nix
index 4f29921b1a19..8e8985df6b5c 100644
--- a/pkgs/by-name/hy/hypre/package.nix
+++ b/pkgs/by-name/hy/hypre/package.nix
@@ -6,7 +6,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "hypre";
+  pname = "hypre";
   version = "2.33.0";
 
   src = fetchFromGitHub {
