From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts-monochrome-emoji: 3.000 ->
Date: Tue, 14 Jan 2025 19:31:29 +0000
Message-ID: <373820.patch.78b1946c1026@nixpkgs.nixlore.dev>
In-Reply-To: <373820@nixpkgs.nixlore.dev>
References: <373820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373820/commits/78b1946c10264e37a1a2e9c60ad0f52e319ed57c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix b/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
index 1cf7b6c5fcdb..8f4e64b7b9a3 100644
--- a/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
+++ b/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "noto-fonts-monochrome-emoji";
-  version = "3.000";
+  version = "";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "fonts";
-    rev = "a73b9ab0a5df191bcfed817159a903911ea7958a";
-    hash = "sha256-qVFU4uZius8oFPJCIL9ek2YdS3jru5mmTHp2L9RIXfg=";
+    rev = "b979dba422e445492b0eb9951ac52ee0b4d648c3";
+    hash = "sha256-cZeMMVUUXGjShTrD5PkPEDMkqnXSuyfIlp6hP8nkXUU=";
     sparseCheckout = [ "ofl/notoemoji" ];
   };
 
