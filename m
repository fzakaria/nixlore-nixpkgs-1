From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debootstrap: 1.0.140_bpo12+1 -> 1.0.145
Date: Sun, 26 Jan 2025 18:01:32 +0000
Message-ID: <377056.patch.f4f16eca2c6d@nixpkgs.nixlore.dev>
In-Reply-To: <377056@nixpkgs.nixlore.dev>
References: <377056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377056/commits/f4f16eca2c6da32362f0b4181af950403136ca3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debootstrap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/debootstrap/package.nix b/pkgs/by-name/de/debootstrap/package.nix
index d34e45cde593..51449d30796c 100644
--- a/pkgs/by-name/de/debootstrap/package.nix
+++ b/pkgs/by-name/de/debootstrap/package.nix
@@ -46,14 +46,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "debootstrap";
-  version = "1.0.140_bpo12+1";
+  version = "1.0.145";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "installer-team";
     repo = "debootstrap";
     tag = finalAttrs.version;
-    hash = "sha256-4vINaMRo6IrZ6e2/DAJ06ODy2BWm4COR1JDSY52upUc=";
+    hash = "sha256-vtVTTpTJCJXq4JuofT86FjcVxTTAW2CFidqf327iXK8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
