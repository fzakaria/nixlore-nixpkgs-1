From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-to-pgp: 1.1.3 -> 1.1.4
Date: Wed, 11 Dec 2024 15:16:05 +0000
Message-ID: <364255.patch.57ae50c8184e@nixpkgs.nixlore.dev>
In-Reply-To: <364255@nixpkgs.nixlore.dev>
References: <364255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364255/commits/57ae50c8184e4782d2a89d32ea9e254f323c25f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-to-pgp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-to-pgp/package.nix b/pkgs/by-name/ss/ssh-to-pgp/package.nix
index 9cadd00f5694..208dfc5148aa 100644
--- a/pkgs/by-name/ss/ssh-to-pgp/package.nix
+++ b/pkgs/by-name/ss/ssh-to-pgp/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "ssh-to-pgp";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "ssh-to-pgp";
     rev = version;
-    sha256 = "sha256-EynI4YQ6yjhMIOSoMM7WgLwI//5moFgdhFLX82J+bSA=";
+    sha256 = "sha256-Pd/bbXwvWHjU2ETKlcODO1F6211JnlK7pU74Mu01UvU=";
   };
 
-  vendorHash = "sha256-ww1CDDGo2r8h0ePvU8PS2owzE1vLTz2m7Z9thsQle7s=";
+  vendorHash = "sha256-69XsFBg7SdvSieQaKUDUESLtAh8cigyt47NQBO3mHpo=";
 
   nativeCheckInputs = [ gnupg ];
   checkPhase = ''
