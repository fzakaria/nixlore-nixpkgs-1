From: "Bruno Pacheco" <spiwocoal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_fishPlugins.hydro:_2022-02-21_=E2=86=92_2024-03-24?=
Date: Mon, 15 Jul 2024 17:01:59 +0000
Message-ID: <327422.patch.07d1ea706f80@nixpkgs.nixlore.dev>
In-Reply-To: <327422@nixpkgs.nixlore.dev>
References: <327422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327422/commits/07d1ea706f80178b4aa6786d561469c46d24113c
X-GitHub-Login: spiwocoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix https://github.com/jorgebucaran/hydro/issues/55
---
 pkgs/shells/fish/plugins/hydro.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
index c8e6eed72582..c7d174641aac 100644
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ b/pkgs/shells/fish/plugins/hydro.nix
@@ -2,13 +2,13 @@
 
 buildFishPlugin rec {
   pname = "hydro";
-  version = "unstable-2022-02-21";
+  version = "unstable-2024-03-24";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "hydro";
-    rev = "d4875065ceea226f58ead97dd9b2417937344d6e";
-    sha256 = "sha256-nXeDnqqOuZyrqGTPEQtYlFvrFvy1bZVMF4CA37b0lsE=";
+    rev = "bc31a5ebc687afbfb13f599c9d1cc105040437e1";
+    sha256 = "sha256-0MMiM0NRbjZPJLAMDXb+Frgm+du80XpAviPqkwoHjDA=";
   };
 
   meta = with lib; {
