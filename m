From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bdf2sfd: 1.1.8 -> 1.1.9
Date: Mon, 24 Mar 2025 20:30:51 +0000
Message-ID: <392850.patch.78e751da5595@nixpkgs.nixlore.dev>
In-Reply-To: <392850@nixpkgs.nixlore.dev>
References: <392850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392850/commits/78e751da5595124c38404717121b22edb5b88259
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bd/bdf2sfd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bd/bdf2sfd/package.nix b/pkgs/by-name/bd/bdf2sfd/package.nix
index 346537061ebd..a1aac904fa2a 100644
--- a/pkgs/by-name/bd/bdf2sfd/package.nix
+++ b/pkgs/by-name/bd/bdf2sfd/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bdf2sfd";
-  version = "1.1.8";
+  version = "1.1.9";
 
   src = fetchFromGitHub {
     owner = "fcambus";
     repo = "bdf2sfd";
     rev = version;
-    sha256 = "sha256-+CPULpy3mqZv0QaXS4kKYWKjifibtcQt7unKGOUTSV0=";
+    sha256 = "sha256-L1fIPZdVP4px73VbnEA6sb28WrmsNUJ2tqLeGPpwDbA=";
   };
 
   nativeBuildInputs = [ cmake ];
