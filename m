From: "EmmChriss" <42001129+EmmChriss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] fishPlugins.hydro: 2024-03-24 -> 2024-11-02
Date: Fri, 14 Feb 2025 09:52:46 +0000
Message-ID: <381997.patch.357afa86266a@nixpkgs.nixlore.dev>
In-Reply-To: <381997@nixpkgs.nixlore.dev>
References: <381997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381997/commits/357afa86266a4bc5cb4671c6909c7198736240ec
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85717e613037fdc123b2b0961f6b414b78bfa46c)
---
 pkgs/shells/fish/plugins/hydro.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
index 4b7a7c3eeb40..d5f4d6522133 100644
--- a/pkgs/shells/fish/plugins/hydro.nix
+++ b/pkgs/shells/fish/plugins/hydro.nix
@@ -6,13 +6,13 @@
 
 buildFishPlugin rec {
   pname = "hydro";
-  version = "0-unstable-2024-03-24";
+  version = "0-unstable-2024-11-02";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "hydro";
-    rev = "bc31a5ebc687afbfb13f599c9d1cc105040437e1";
-    hash = "sha256-0MMiM0NRbjZPJLAMDXb+Frgm+du80XpAviPqkwoHjDA=";
+    rev = "9c93b89573bd722f766f2190a862ae55e728f6ba";
+    hash = "sha256-QYq4sU41/iKvDUczWLYRGqDQpVASF/+6brJJ8IxypjE=";
   };
 
   meta = with lib; {
