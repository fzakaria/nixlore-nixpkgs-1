From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-autosuggestions-abbreviations-strategy: 1.1.1 -> 1.1.2
Date: Tue, 01 Jul 2025 09:34:20 +0000
Message-ID: <421441.patch.108d063ec154@nixpkgs.nixlore.dev>
In-Reply-To: <421441@nixpkgs.nixlore.dev>
References: <421441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421441/commits/108d063ec154e7bccf68cea0934e36decb6bdf5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zs/zsh-autosuggestions-abbreviations-strategy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix b/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix
index f4fe40c75ba5..493241d9cabe 100644
--- a/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix
+++ b/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-autosuggestions-abbreviations-strategy";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "olets";
     repo = "zsh-autosuggestions-abbreviations-strategy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-j2Xx8EWcSRntY7gqK9X1/rn3siZgNdL7ht4CyfAA+yY=";
+    hash = "sha256-eW3k183Y3+FERw5VHKf/T0huJl9hfMY+6Wu/WifI7gw=";
   };
 
   installPhase = ''
