From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ethash: 1.0.1 -> 1.1.0
Date: Fri, 14 Feb 2025 13:23:47 +0000
Message-ID: <382043.patch.361013dd5c06@nixpkgs.nixlore.dev>
In-Reply-To: <382043@nixpkgs.nixlore.dev>
References: <382043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382043/commits/361013dd5c06e4b4774c889d356164df8e0a3b41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/ethash/package.nix b/pkgs/by-name/et/ethash/package.nix
index 6abff5b969df..d3338399f103 100644
--- a/pkgs/by-name/et/ethash/package.nix
+++ b/pkgs/by-name/et/ethash/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ethash";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "chfast";
     repo = "ethash";
     rev = "v${version}";
-    sha256 = "sha256-BjgfWDn72P4NJhzq0ySW8bvZI3AQB9jOaRqFIeCfJ8k=";
+    sha256 = "sha256-sLa+lXC+UvqFEoC/ZfoRlotkNhUaqhLtDKHtbH2xa/k=";
   };
 
   nativeBuildInputs = [
