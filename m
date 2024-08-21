From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dualsensectl: 0.5 -> 0.6
Date: Wed, 21 Aug 2024 06:29:12 +0000
Message-ID: <336274.patch.442b331aa9a7@nixpkgs.nixlore.dev>
In-Reply-To: <336274@nixpkgs.nixlore.dev>
References: <336274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336274/commits/442b331aa9a7afeca6feb6db2d1f12dd0fb921c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dualsensectl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dualsensectl/package.nix b/pkgs/by-name/du/dualsensectl/package.nix
index 63eefab713dc..347edafa9aee 100644
--- a/pkgs/by-name/du/dualsensectl/package.nix
+++ b/pkgs/by-name/du/dualsensectl/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dualsensectl";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "nowrep";
     repo = "dualsensectl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+OSp9M0A0J4nm7ViDXG63yrUZuZxR7gyckwSCdy3qm0=";
+    hash = "sha256-Wu3TcnHoMZELC7I2PlE8z00+CycgpNd6SiZd5MjYD+I=";
   };
 
   postPatch = ''
