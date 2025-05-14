From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] please-cli: 0.4.2 -> 0.4.3
Date: Wed, 14 May 2025 15:12:35 +0000
Message-ID: <407054.patch.003f7fac4598@nixpkgs.nixlore.dev>
In-Reply-To: <407054@nixpkgs.nixlore.dev>
References: <407054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407054/commits/003f7fac45989089f6cdb2f5034a65f266e3da96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/please-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/please-cli/package.nix b/pkgs/by-name/pl/please-cli/package.nix
index 24a1ecc940cb..80f895828b2d 100644
--- a/pkgs/by-name/pl/please-cli/package.nix
+++ b/pkgs/by-name/pl/please-cli/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "please-cli";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "TNG";
     repo = "please-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wgH/43CQ8LCOwoidv9ciOiquHKoWAB6qlpeKN/JdcEc=";
+    hash = "sha256-Kpb36Fm49Cxr3PMlSoUfTNEMNmWFktgEoej1904DmEE=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
