From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grml-zsh-config: 0.20.1 -> 0.21.1
Date: Thu, 03 Sep 2026 01:10:35 +0000
Message-ID: <559341.patch.1254db67793b@nixpkgs.nixlore.dev>
In-Reply-To: <559341@nixpkgs.nixlore.dev>
References: <559341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559341/commits/1254db67793b98f04527bcc93e47166bd801814a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grml-zsh-config/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grml-zsh-config/package.nix b/pkgs/by-name/gr/grml-zsh-config/package.nix
index 92dbdec97673..80b05cd207d8 100644
--- a/pkgs/by-name/gr/grml-zsh-config/package.nix
+++ b/pkgs/by-name/gr/grml-zsh-config/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "grml-zsh-config";
-  version = "0.20.1";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "grml";
     repo = "grml-etc-core";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-BuKAVdJ0N8Gzr8vdIyDfki/y82VNYO6/pw/kyYs1of4=";
+    sha256 = "sha256-DlX0FBRco/ZrXNbZOm9KKc5UfDLpt38hapuriIUCpLs=";
   };
 
   strictDeps = true;
