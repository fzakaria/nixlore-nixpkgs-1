From: "Bintang Adiputra Pratama" <bintangadiputra@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapper: 4.4.2 -> 4.4.4
Date: Tue, 16 Jul 2024 13:58:27 +0000
Message-ID: <327660.patch.b59d55f186a4@nixpkgs.nixlore.dev>
In-Reply-To: <327660@nixpkgs.nixlore.dev>
References: <327660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327660/commits/b59d55f186a4963950ef1f54b4974d59f357f12d
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keymapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
index 984cc9724c55..191ffc14a8ad 100644
--- a/pkgs/tools/inputmethods/keymapper/default.nix
+++ b/pkgs/tools/inputmethods/keymapper/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "4.4.2";
+  version = "4.4.4";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     rev = finalAttrs.version;
-    hash = "sha256-JMDUsWjzqe7JaOqowMmgG3sVJt54YSM75uS9TeF7bsc=";
+    hash = "sha256-TNUln6K8iECtucCLZ7NIFqVsHX/FS32otabxmuRANq8=";
   };
 
   # all the following must be in nativeBuildInputs
