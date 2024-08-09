From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sophus: 1.22.10 -> 1.24.6
Date: Fri, 09 Aug 2024 09:53:08 +0000
Message-ID: <333408.patch.03edcfd04d23@nixpkgs.nixlore.dev>
In-Reply-To: <333408@nixpkgs.nixlore.dev>
References: <333408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333408/commits/03edcfd04d2334d654d3c3dd5ca7655b4338619f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sophus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sophus/package.nix b/pkgs/by-name/so/sophus/package.nix
index e748e864d0ce..aa1f6639a4db 100644
--- a/pkgs/by-name/so/sophus/package.nix
+++ b/pkgs/by-name/so/sophus/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sophus";
-  version = "1.22.10";
+  version = "1.24.6";
 
   src = fetchFromGitHub {
     owner = "strasdat";
     repo = "Sophus";
     rev = finalAttrs.version;
-    hash = "sha256-TNuUoL9r1s+kGE4tCOGFGTDv1sLaHJDUKa6c9x41Z7w=";
+    hash = "sha256-k5t3kSUrH6B1f60dtqq3Ai4R4D2h+Ld+6Cpljl/AN0w=";
   };
 
   nativeBuildInputs = [
