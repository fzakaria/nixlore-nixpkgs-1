From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerstat: 0.04.03 -> 0.04.04
Date: Wed, 26 Feb 2025 14:22:52 +0000
Message-ID: <385269.patch.bb4ea77341fd@nixpkgs.nixlore.dev>
In-Reply-To: <385269@nixpkgs.nixlore.dev>
References: <385269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385269/commits/bb4ea77341fd8d1fb049a97a2577a51e3be541d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powerstat/package.nix b/pkgs/by-name/po/powerstat/package.nix
index 1a4838d5bb48..701165cec30b 100644
--- a/pkgs/by-name/po/powerstat/package.nix
+++ b/pkgs/by-name/po/powerstat/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "powerstat";
-  version = "0.04.03";
+  version = "0.04.04";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = pname;
     rev = "V${version}";
-    hash = "sha256-Y9djoy2RaEe4j+1g+9Q2MxEpVzPMA8oyJ92hlQm3Lqg=";
+    hash = "sha256-M0DgY70EDGPOyLHVTEgLFJ1k9qoi2hgVV0WryIJeGOI=";
   };
 
   installFlags = [
