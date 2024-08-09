From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubuntu-sans: 1.004 -> 1.006
Date: Fri, 09 Aug 2024 00:47:09 +0000
Message-ID: <333327.patch.c19c3c3927bf@nixpkgs.nixlore.dev>
In-Reply-To: <333327@nixpkgs.nixlore.dev>
References: <333327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333327/commits/c19c3c3927bf96d6dc0eff6bc79d5cb45101e4b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubuntu-sans/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ub/ubuntu-sans/package.nix b/pkgs/by-name/ub/ubuntu-sans/package.nix
index e85ee4333d6b..a9e00422dff0 100644
--- a/pkgs/by-name/ub/ubuntu-sans/package.nix
+++ b/pkgs/by-name/ub/ubuntu-sans/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ubuntu-sans";
-  version = "1.004";
+  version = "1.006";
 
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "Ubuntu-Sans-fonts";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TJHhRGBPDrYOAmOKyMaLcL2ugr4Bw2J6ErovglNx648=";
+    hash = "sha256-PvDNQaOgJUb3/ubhqVSUMfinxfbhuQ0BnqYs3xshrhc=";
   };
 
   installPhase = ''
