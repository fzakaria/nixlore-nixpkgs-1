From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasm: 2.3.6 -> 2.3.7
Date: Mon, 23 Jun 2025 19:17:11 +0000
Message-ID: <419348.patch.7676e88c94f4@nixpkgs.nixlore.dev>
In-Reply-To: <419348@nixpkgs.nixlore.dev>
References: <419348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419348/commits/7676e88c94f4ec396bc025d9b90b8821d324cafd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rasm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rasm/package.nix b/pkgs/by-name/ra/rasm/package.nix
index caf7289e1e73..d03ea5890e21 100644
--- a/pkgs/by-name/ra/rasm/package.nix
+++ b/pkgs/by-name/ra/rasm/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rasm";
-  version = "2.3.6";
+  version = "2.3.7";
 
   src = fetchFromGitHub {
     owner = "EdouardBERGE";
     repo = "rasm";
     rev = "v${version}";
-    hash = "sha256-U4bsOU76eNGBSDVEduxqbKqxcq7tIHQZldbe/ElZm+A=";
+    hash = "sha256-KW33PrQply22PYKmz+KLImesSR275SwgLGc/dsBO3Tw=";
   };
 
   # by default the EXEC variable contains `rasm.exe`
