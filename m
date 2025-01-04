From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] health-check: 0.04.00 -> 0.04.01
Date: Sat, 04 Jan 2025 12:44:06 +0000
Message-ID: <370844.patch.f3987c0e684b@nixpkgs.nixlore.dev>
In-Reply-To: <370844@nixpkgs.nixlore.dev>
References: <370844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370844/commits/f3987c0e684bca9fb6c0319cf8d63af3bdb92709
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/health-check/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/health-check/package.nix b/pkgs/by-name/he/health-check/package.nix
index 9c1ab924fec9..01770abacf77 100644
--- a/pkgs/by-name/he/health-check/package.nix
+++ b/pkgs/by-name/he/health-check/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "health-check";
-  version = "0.04.00";
+  version = "0.04.01";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = pname;
     rev = "V${version}";
-    hash = "sha256-CPKXpPpdagq3UnTk8Z58WtSPek8L79totKX+Uh6foVg=";
+    hash = "sha256-sBhFH9BNRQ684ydqh8p4TtFwO+Aygu4Ke4+/nNMlZ/E=";
   };
 
   buildInputs = [
