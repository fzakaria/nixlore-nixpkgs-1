From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giza: 1.4.1 -> 1.4.2
Date: Mon, 02 Dec 2024 13:25:07 +0000
Message-ID: <361086.patch.8341a07bf55e@nixpkgs.nixlore.dev>
In-Reply-To: <361086@nixpkgs.nixlore.dev>
References: <361086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361086/commits/8341a07bf55e1ce4ea214bfd2c11f771c237a598
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/giza/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/giza/package.nix b/pkgs/by-name/gi/giza/package.nix
index 1658970c8b33..d87451cba063 100644
--- a/pkgs/by-name/gi/giza/package.nix
+++ b/pkgs/by-name/gi/giza/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "giza";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "danieljprice";
     repo = "giza";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-spb46IoySf6DM454adcWmqqLlzNA2HK9z29TzOCECJ4=";
+    hash = "sha256-fFju6nyOn/zdN/ygje+pOt67vgycqllX9gRYPi3ipVM=";
   };
 
   nativeBuildInputs = [
