From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jftui: 0.7.2 -> 0.7.3
Date: Sun, 13 Apr 2025 00:42:50 +0000
Message-ID: <398247.patch.d6e813021b77@nixpkgs.nixlore.dev>
In-Reply-To: <398247@nixpkgs.nixlore.dev>
References: <398247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398247/commits/d6e813021b778d8c3520de79645afbb6c1d08845
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jftui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jf/jftui/package.nix b/pkgs/by-name/jf/jftui/package.nix
index 7bc4cbb10639..2221b7be1c9f 100644
--- a/pkgs/by-name/jf/jftui/package.nix
+++ b/pkgs/by-name/jf/jftui/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "jftui";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "Aanok";
     repo = "jftui";
     rev = "v${version}";
-    sha256 = "sha256-w5DK9B3D3/9VExAQktigVPim33VfpoQPHUZefAS3pWQ=";
+    sha256 = "sha256-UN3OfOaRdwjwgwrgXnmbS5hrm4YIEsrSXQBDbZodZ78=";
   };
 
   nativeBuildInputs = [
