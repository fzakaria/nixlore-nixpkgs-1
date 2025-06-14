From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpr: 1.11.2 -> 1.12.0
Date: Sat, 14 Jun 2025 14:26:54 +0000
Message-ID: <416704.patch.cbfe24171a5f@nixpkgs.nixlore.dev>
In-Reply-To: <416704@nixpkgs.nixlore.dev>
References: <416704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416704/commits/cbfe24171a5f92777886440e75f0d52810a1c8a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpr/package.nix b/pkgs/by-name/cp/cpr/package.nix
index 7e9cc4aa2b4b..ef29bd248a54 100644
--- a/pkgs/by-name/cp/cpr/package.nix
+++ b/pkgs/by-name/cp/cpr/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpr";
-  version = "1.11.2";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "libcpr";
     repo = "cpr";
     tag = finalAttrs.version;
-    hash = "sha256-nKX9AYVC4e3B+vOzXWZu8S4I5BNpKnqkFJ2e8bVAUE4=";
+    hash = "sha256-OkOyh2ibt/jX/Dc+TB1uSlWtzEhdSQwHVN96oCOh2yM=";
   };
 
   nativeBuildInputs = [
