From: "Kyle Hendricks" <kyle-github@mail.hendricks.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gasket: 1.0-18 -> 1.0-18-unstable-2023-09-05
Date: Tue, 12 Dec 2023 01:37:28 +0000
Message-ID: <273686.patch.528365383f85@nixpkgs.nixlore.dev>
In-Reply-To: <273686@nixpkgs.nixlore.dev>
References: <273686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273686/commits/528365383f85194ac9b330534cc2aaf9b7969f8f
X-GitHub-Login: kylehendricks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/gasket-driver/compare/97aeba..09385d

Most importantly, this fixes building on kernels >= 6.4.
---
 pkgs/os-specific/linux/gasket/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/gasket/default.nix b/pkgs/os-specific/linux/gasket/default.nix
index c0790ae6a278..b9aebacca641 100644
--- a/pkgs/os-specific/linux/gasket/default.nix
+++ b/pkgs/os-specific/linux/gasket/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gasket";
-  version = "1.0-18";
+  version = "1.0-18-unstable-2023-09-05";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "gasket-driver";
-    rev = "97aeba584efd18983850c36dcf7384b0185284b3";
-    sha256 = "pJwrrI7jVKFts4+bl2xmPIAD01VKFta2SRuElerQnTo=";
+    rev = "09385d485812088e04a98a6e1227bf92663e0b59";
+    sha256 = "fcnqCBh04e+w8g079JyuyY2RPu34M+/X+Q8ObE+42i4=";
   };
 
   makeFlags = [
