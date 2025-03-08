From: "Victor B." <contact@itsvic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: 2.6.0 -> 2.6.1
Date: Sat, 08 Mar 2025 22:26:15 +0000
Message-ID: <388310.patch.9f209c3a14ec@nixpkgs.nixlore.dev>
In-Reply-To: <388310@nixpkgs.nixlore.dev>
References: <388310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388310/commits/9f209c3a14ec8b081fe86772bd349d6de1cd2585
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 72be06630aa1..0bd0e4c2e23e 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -7,12 +7,12 @@
 
 appimageTools.wrapType2 rec {
   pname = "cider-2";
-  version = "2.6.0";
+  version = "2.6.1";
 
   src = requireFile {
     name = "cider-linux-x64.AppImage";
     url = "https://cidercollective.itch.io/cider";
-    sha256 = "18by764idifnjs5h2cydv4qjm7w95lzdlxjkscp289w3jdpbmd05";
+    sha256 = "0qjhsssccxiq92zs04zhi53bkaf2qwfq7ryic1w9sha59ffyxqbf";
   };
 
   nativeBuildInputs = [ makeWrapper ];
