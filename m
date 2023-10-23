From: "Nico Pulido-Mateo" <13149442+npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: 1.7.5 -> 1.7.6
Date: Mon, 23 Oct 2023 15:12:21 +0000
Message-ID: <262958.patch.af557a587bc6@nixpkgs.nixlore.dev>
In-Reply-To: <262958@nixpkgs.nixlore.dev>
References: <262958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262958/commits/af557a587bc65669154d30607affd0d416f2b938
X-GitHub-Login: npulidomateo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/typora/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
index 5332e0b5d05b..936cc9f7bb87 100644
--- a/pkgs/applications/editors/typora/default.nix
+++ b/pkgs/applications/editors/typora/default.nix
@@ -22,10 +22,10 @@
 
 let
   pname = "typora";
-  version = "1.7.5";
+  version = "1.7.6";
   src = fetchurl {
     url = "https://download.typora.io/linux/typora_${version}_amd64.deb";
-    hash = "sha256-4Q+fx1kNu98+nxnI/7hLhE6zOdNsaAiAnW6xVd+hZOI=";
+    hash = "sha256-o91elUN8sFlzVfIQj29amsiUdSBjZc51tLCO+Qfar6c=";
   };
 
   typoraBase = stdenv.mkDerivation {
