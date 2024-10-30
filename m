From: "A cursed quail" <quail@cursedquail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beancount-language-server: 1.3.5 -> 1.3.6
Date: Wed, 30 Oct 2024 22:10:49 +0000
Message-ID: <352472.patch.a1f87962408e@nixpkgs.nixlore.dev>
In-Reply-To: <352472@nixpkgs.nixlore.dev>
References: <352472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352472/commits/a1f87962408e564a2af46cab0cd789be2d915d6c
X-GitHub-Login: cursedquail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds locally on my x86_64 nixos machine
---
 .../language-servers/beancount-language-server/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/language-servers/beancount-language-server/default.nix b/pkgs/development/tools/language-servers/beancount-language-server/default.nix
index d01732da1212..ed65cd8ee86e 100644
--- a/pkgs/development/tools/language-servers/beancount-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/beancount-language-server/default.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "beancount-language-server";
-  version = "1.3.5";
+  version = "1.3.6";
 
   src = fetchFromGitHub {
     owner = "polarmutex";
     repo = "beancount-language-server";
     rev = "v${version}";
-    hash = "sha256-Z8Gc3QbnFGzF1mNjlbazz7OiDpQxY3HcaBKd32XjQCY=";
+    hash = "sha256-U23e32Xfa0j+U/CrCZzKjipaA0Yv5szbtTHJWWL52K4=";
   };
 
-  cargoHash = "sha256-WMrh4toFqd+G30ZZxC+kT/Q07gn+3p80oKECASD48wc=";
+  cargoHash = "sha256-OvhG+O+uHHf7e9p3vibrPt9fuGzEqG+l3GGfNwoqXBU=";
 
   doInstallCheck = true;
   postInstallCheck = ''
