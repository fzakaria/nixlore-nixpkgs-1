From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signalbackup-tools: 20250701-1 -> 20250707
Date: Wed, 09 Jul 2025 18:06:04 +0000
Message-ID: <423852.patch.f4b97d7de385@nixpkgs.nixlore.dev>
In-Reply-To: <423852@nixpkgs.nixlore.dev>
References: <423852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423852/commits/f4b97d7de385c5bfea1d43c4b3196ccd3b1eb38b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signalbackup-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signalbackup-tools/package.nix b/pkgs/by-name/si/signalbackup-tools/package.nix
index e66e6e779833..0c1f3cdacdbd 100644
--- a/pkgs/by-name/si/signalbackup-tools/package.nix
+++ b/pkgs/by-name/si/signalbackup-tools/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "signalbackup-tools";
-  version = "20250701-1";
+  version = "20250707";
 
   src = fetchFromGitHub {
     owner = "bepaald";
     repo = "signalbackup-tools";
     rev = version;
-    hash = "sha256-lkVbDtdvgaPIHOf/TrDVaFP1W5EvuyQ5X+HfTc6CbeQ=";
+    hash = "sha256-pKrTSpkMYr5riyOKb/u7sAThPesi0BnP85QUdvpgnq0=";
   };
 
   nativeBuildInputs =
