From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bdsync: 0.11.3 -> 0.11.4
Date: Sun, 13 Apr 2025 00:41:46 +0000
Message-ID: <398246.patch.67a3eee95380@nixpkgs.nixlore.dev>
In-Reply-To: <398246@nixpkgs.nixlore.dev>
References: <398246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398246/commits/67a3eee95380769f6863724f135a2eecb8eec94b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bd/bdsync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bd/bdsync/package.nix b/pkgs/by-name/bd/bdsync/package.nix
index 009bf3b6d855..5e4bfad04385 100644
--- a/pkgs/by-name/bd/bdsync/package.nix
+++ b/pkgs/by-name/bd/bdsync/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bdsync";
-  version = "0.11.3";
+  version = "0.11.4";
 
   src = fetchFromGitHub {
     owner = "rolffokkens";
     repo = "bdsync";
     rev = "v${version}";
-    sha256 = "sha256-58yoF6s0WjH+1mTY7X5OX53YgcnDmGxoCR8Kvl6lP+A=";
+    sha256 = "sha256-uvP26gdyIPC+IHxO5CYVuabfT4mnoWDOyaLTplYCW0I=";
   };
 
   nativeBuildInputs = [
