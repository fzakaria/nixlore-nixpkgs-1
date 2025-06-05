From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] bc-soci: linphone-4.4.1 -> linphone-5.2.6
Date: Thu, 05 Jun 2025 22:40:11 +0000
Message-ID: <414360.patch.82634d78546c@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/82634d78546c2555f849d663e868fdb8fc9f869b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/development/libraries/soci/bc-soci.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/soci/bc-soci.nix b/pkgs/development/libraries/soci/bc-soci.nix
index 1d8d4bc1e46a..da994b0ac42f 100644
--- a/pkgs/development/libraries/soci/bc-soci.nix
+++ b/pkgs/development/libraries/soci/bc-soci.nix
@@ -10,15 +10,15 @@
 
 stdenv.mkDerivation {
   pname = "bc-soci";
-  version = "linphone-4.4.1";
+  version = "linphone-5.2.6";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
     group = "BC";
     owner = "public/external";
     repo = "soci";
-    rev = "bc8ce0c5628dd48eca6ef5ce0a0a2f52547d88b6";
-    sha256 = "sha256-qo26aYp/G2C6UkGA1qkHQwTKD5go7TQ9JWxb9xtbe6M=";
+    rev = "d26d42eae02051ccbc53e8684cbc8b5aeb6cea13";
+    sha256 = "sha256-L40HxTmYIM7eAtD4/8Ag8EddKorOcUUtTRywxpQKpcE=";
   };
 
   patches = [
