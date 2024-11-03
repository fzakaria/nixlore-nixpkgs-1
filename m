From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f2: 1.9.1 -> 2.0.0
Date: Sun, 03 Nov 2024 02:54:11 +0000
Message-ID: <353266.patch.d7efcec934a6@nixpkgs.nixlore.dev>
In-Reply-To: <353266@nixpkgs.nixlore.dev>
References: <353266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353266/commits/d7efcec934a6f9ed731923cd873902355425078b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f2/f2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
index f97c2b8e80c6..7c1b413bc2d6 100644
--- a/pkgs/by-name/f2/f2/package.nix
+++ b/pkgs/by-name/f2/f2/package.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "f2";
-  version = "1.9.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "ayoisaiah";
     repo = "f2";
     rev = "v${version}";
-    sha256 = "sha256-vpyI6WtK/0UpPiB8y+HpPd0IsKKkMHa/eIreYo32iAA=";
+    sha256 = "sha256-njxjXdedhKK7bn9XmQte6CrEiZlHQ+4C2lulrqmwaKQ=";
   };
 
-  vendorHash = "sha256-Bz3Igjcyq4rkMkgv1J3+JiAqroAjxyAvHw4d4eZJgAM=";
+  vendorHash = "sha256-BtumgNz21AcUdeL2PBPCDIAfMZdz+IiSUBf4t3rDZ/s=";
 
   ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
 
