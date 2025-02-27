From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpustat: 0.02.21 -> 0.03.00
Date: Thu, 27 Feb 2025 00:55:37 +0000
Message-ID: <385431.patch.fdc9c1f032f3@nixpkgs.nixlore.dev>
In-Reply-To: <385431@nixpkgs.nixlore.dev>
References: <385431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385431/commits/fdc9c1f032f3bcdd0219867c0e0498b0f744c299
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpustat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpustat/package.nix b/pkgs/by-name/cp/cpustat/package.nix
index 515f121b3152..033cae39c740 100644
--- a/pkgs/by-name/cp/cpustat/package.nix
+++ b/pkgs/by-name/cp/cpustat/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cpustat";
-  version = "0.02.21";
+  version = "0.03.00";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "cpustat";
     tag = "V${version}";
-    hash = "sha256-Rxoj2pnQ/tEUzcsFT1F+rU960b4Th3hqZU2YR6YGwZQ=";
+    hash = "sha256-wvCaMmWKEzanwgDBL2+8qAIIIKfGNi0O2J+SUXOx508=";
   };
 
   buildInputs = [
