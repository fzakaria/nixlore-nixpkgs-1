From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultimate-doom-builder: 4348 -> 4350
Date: Fri, 11 Dec 2026 17:03:43 +0000
Message-ID: <600910.patch.2ed79d7a34bd@nixpkgs.nixlore.dev>
In-Reply-To: <600910@nixpkgs.nixlore.dev>
References: <600910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600910/commits/2ed79d7a34bddd6b50979c84a8871a9ac5251bd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultimate-doom-builder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
index e90574b75d89..fa4c03a53546 100644
--- a/pkgs/by-name/ul/ultimate-doom-builder/package.nix
+++ b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ultimate-doom-builder";
-  version = "4348";
+  version = "4350";
 
   src = fetchFromGitHub {
     owner = "UltimateDoomBuilder";
     repo = "UltimateDoomBuilder";
     tag = "R${finalAttrs.version}";
-    hash = "sha256-6L8dND/QGK4j5rllO7RyErPDb4x04vAbIZC1BYJME9c=";
+    hash = "sha256-tG2tg0j0J/lnX6CFTX27zuPf2HMCdXOqrhCzcTwznK0=";
     # The build embeds the commit count and short hash, which upstream reads from git
     deepClone = true;
     postFetch = ''
