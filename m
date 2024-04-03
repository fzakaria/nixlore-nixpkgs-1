From: "nyadiia" <nyadiia@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] squashme, md5 -> sha256
Date: Wed, 03 Apr 2024 18:30:21 +0000
Message-ID: <301317.patch.c9016eecfedb@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/c9016eecfedb572940ff098a0a2b8e02ce2df1cc
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/mplab-x/default.nix b/pkgs/applications/editors/mplab-x/default.nix
index 6e7fba4e6a27..b3eca83f7aaf 100644
--- a/pkgs/applications/editors/mplab-x/default.nix
+++ b/pkgs/applications/editors/mplab-x/default.nix
@@ -13,9 +13,7 @@ in stdenvNoCC.mkDerivation rec {
   src = fetchurl {
     url =
       "https://ww1.microchip.com/downloads/aemDocuments/documents/DEV/ProductDocuments/SoftwareTools/MPLABX-v${version}-linux-installer.tar";
-    # hash = "sha256-zs77CsuKFUCGYwUiv4ZZLm8HZLskxm3zP8HoGMUHdWA=";
-    # hash = "sha256-6628a28ee082e1c39f27931d30367e2f2500cea2090cb4cdf779caa19b694c61";
-    hash = "md5-0qbJdKBZezdzTtoOeVKumA==";
+    hash = "sha256-ZiiijuCC4cOfJ5MdMDZ+LyUAzqIJDLTN93nKoZtpTGE=";
     # The Microchip server requires this Referer to allow the download.
     curlOptsList = [
       "--referer"
