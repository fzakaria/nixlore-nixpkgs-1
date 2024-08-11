From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmage: 1.4.51-dev_2024-01-30_19-35 -> 1.4.51-dev_2024-06-06_19-55
Date: Sun, 11 Aug 2024 11:01:12 +0000
Message-ID: <333894.patch.aef6c5d163a9@nixpkgs.nixlore.dev>
In-Reply-To: <333894@nixpkgs.nixlore.dev>
References: <333894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333894/commits/aef6c5d163a96d4224b7414e376d520faf8d6615
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/xm/xmage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmage/package.nix b/pkgs/by-name/xm/xmage/package.nix
index 31b4b0aa883c..b126e309bf78 100644
--- a/pkgs/by-name/xm/xmage/package.nix
+++ b/pkgs/by-name/xm/xmage/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmage";
-  version = "1.4.51-dev_2024-01-30_19-35";
+  version = "1.4.51-dev_2024-06-06_19-55";
 
   src = fetchurl {
     url = "http://xmage.today/files/mage-full_${finalAttrs.version}.zip";
-    sha256 = "sha256-ogi0hd2FoulTnc3gg5cpLwr4Jln71YA0WBBZFOT6apg=";
+    sha256 = "sha256-fYnVQBta7cJqZyPZ7r1PvLp1Kw6U0pqcmeB2e+lgA24=";
   };
 
   preferLocalBuild = true;
