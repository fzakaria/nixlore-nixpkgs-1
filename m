From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devpod: 0.5.20 -> 0.6.13
Date: Thu, 03 Oct 2024 11:05:26 +0000
Message-ID: <346139.patch.fbf9b98c8706@nixpkgs.nixlore.dev>
In-Reply-To: <346139@nixpkgs.nixlore.dev>
References: <346139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346139/commits/fbf9b98c8706d9330ec10fd3aae2b70911755e5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
index 43af00e5814d..9e91eaec6422 100644
--- a/pkgs/development/tools/devpod/default.nix
+++ b/pkgs/development/tools/devpod/default.nix
@@ -23,13 +23,13 @@
 
 let
   pname = "devpod";
-  version = "0.5.20";
+  version = "0.6.13";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-8LbqrOKC1als3Xm6ZuU2AySwT0UWjLN2xh+/CvioYew=";
+    sha256 = "sha256-m1hKx1OirNnPsDTQhCjjk/P3IEtaCrXSBF/BYFCc+Uc=";
   };
 
   meta = with lib; {
