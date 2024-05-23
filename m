From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] tests/morph-browser: ubuntu_font_family -> ubuntu-classic
Date: Thu, 23 May 2024 12:48:55 +0000
Message-ID: <313977.patch.47e508ba3665@nixpkgs.nixlore.dev>
In-Reply-To: <313977@nixpkgs.nixlore.dev>
References: <313977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313977/commits/47e508ba36653578af343f3a465d46a5883183e1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/morph-browser.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/morph-browser.nix b/nixos/tests/morph-browser.nix
index 859e6bb47646..65ad4d85cc12 100644
--- a/nixos/tests/morph-browser.nix
+++ b/nixos/tests/morph-browser.nix
@@ -23,7 +23,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
     fonts.packages = with pkgs; [
       # Intended font & helps with OCR
-      ubuntu_font_family
+      ubuntu-classic
     ];
   };
 
