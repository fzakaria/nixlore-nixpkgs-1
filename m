From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] bc-decaf: unstable-2022-07-20 -> linphone-5.2.6
Date: Thu, 05 Jun 2025 22:40:03 +0000
Message-ID: <414360.patch.eedb734bb594@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/eedb734bb5948fbf425f49f077f071a1953e384e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/bc/bc-decaf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bc/bc-decaf/package.nix b/pkgs/by-name/bc/bc-decaf/package.nix
index 30535e1206c6..d0ca36d74d8f 100644
--- a/pkgs/by-name/bc/bc-decaf/package.nix
+++ b/pkgs/by-name/bc/bc-decaf/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "bc-decaf";
-  version = "unstable-2022-07-20";
+  version = "linphone-5.2.6";
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
@@ -20,8 +20,8 @@ stdenv.mkDerivation {
     group = "BC";
     owner = "public/external";
     repo = "decaf";
-    rev = "876ddb4d465c94f97beba1be450e8538d866cc5d";
-    sha256 = "sha256-QFOAgLiPbG2ZdwKoCOrVD5/sPq9IH4rtAWnnk/rZWcs=";
+    rev = "63ad363f92eb50bc09ed3be8574f84650ed377a9";
+    sha256 = "sha256-KgjRSif/aG5AITXgH4aDsFdJ0moj/mT9z9d2iEVoioI=";
   };
 
   # Do not build static libraries and do not enable -Werror
