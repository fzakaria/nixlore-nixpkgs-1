From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunxi-tools: 0-unstable-2024-10-13 -> 0-unstable-2025-03-07
Date: Wed, 19 Mar 2025 13:00:08 +0000
Message-ID: <391279.patch.1f255e5ccd35@nixpkgs.nixlore.dev>
In-Reply-To: <391279@nixpkgs.nixlore.dev>
References: <391279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391279/commits/1f255e5ccd35b05c1cfef6aa1754441f93140c56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunxi-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
index 075b94148822..c6ec1b65cd04 100644
--- a/pkgs/by-name/su/sunxi-tools/package.nix
+++ b/pkgs/by-name/su/sunxi-tools/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "sunxi-tools";
-  version = "0-unstable-2024-10-13";
+  version = "0-unstable-2025-03-07";
 
   src = fetchFromGitHub {
     owner = "linux-sunxi";
     repo = "sunxi-tools";
-    rev = "29d48c3c39d74200fb35b5750f99d06a4886bf2e";
-    sha256 = "sha256-IUgAM/wVHGbidJ2bfLcTIdXg7wxEjxCg1IA8FtDFpR4=";
+    rev = "4390ca668f3b2e62f885edb6952b189c4489d83d";
+    sha256 = "sha256-TwMV+hsbfARrns1ZimYTXNdGS8E9gIal6NqXBzsQjAc=";
   };
 
   nativeBuildInputs = [ pkg-config ];
