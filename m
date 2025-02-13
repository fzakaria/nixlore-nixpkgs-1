From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] crystal: drop binaryCrystal_1_2 dependency from < 1.10
Date: Thu, 13 Feb 2025 14:37:37 +0000
Message-ID: <381772.patch.4c2c01b861f9@nixpkgs.nixlore.dev>
In-Reply-To: <381772@nixpkgs.nixlore.dev>
References: <381772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381772/commits/4c2c01b861f9a236b4f318086863e39355306247
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index d4772476a12b..f8195c2e7775 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -242,16 +242,6 @@ let
     });
 in
 rec {
-  binaryCrystal_1_2 = genericBinary {
-    version = "1.2.2";
-    sha256s = {
-      x86_64-linux = "sha256-sW5nhihW/6Dkq95i3vJNWs2D1CtQhujhxVbgQCAas6E=";
-      aarch64-darwin = "sha256-4VB4yYGl1/YeYSsHOZq7fdeQ8IQMfloAPhEU0iKrvxs=";
-      x86_64-darwin = "sha256-4VB4yYGl1/YeYSsHOZq7fdeQ8IQMfloAPhEU0iKrvxs=";
-      aarch64-linux = "sha256-QgPKUDFyodqY1+b85AybSpbbr0RmfISdNpB08Wf34jo=";
-    };
-  };
-
   binaryCrystal_1_10 = genericBinary {
     version = "1.10.1";
     sha256s = {
