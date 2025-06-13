From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davis: 5.0.2 -> 5.1.2
Date: Fri, 13 Jun 2025 06:10:54 +0000
Message-ID: <416345.patch.fe7b8e2a0ab7@nixpkgs.nixlore.dev>
In-Reply-To: <416345@nixpkgs.nixlore.dev>
References: <416345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416345/commits/fe7b8e2a0ab7e8b7ef4d4b7eef5bf7293765f9f1
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relase notes:
- https://github.com/tchapi/davis/releases/tag/v5.1.2
- https://github.com/tchapi/davis/releases/tag/v5.1.1
- https://github.com/tchapi/davis/releases/tag/v5.1.0
---
 pkgs/by-name/da/davis/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
index 3a0709b507f5..951fb1d78212 100644
--- a/pkgs/by-name/da/davis/package.nix
+++ b/pkgs/by-name/da/davis/package.nix
@@ -7,16 +7,18 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "davis";
-  version = "5.0.2";
+  version = "5.1.2";
 
   src = fetchFromGitHub {
     owner = "tchapi";
     repo = "davis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zl+6nrgspyg6P9gqYwah81Z6Mtni6nUlCp4gTjJWn9M=";
+    hash = "sha256-Z2e5QRyyJeisWLi2tZJZNAXrO3/DL6v2Nvxd0+SC6EU=";
   };
 
-  vendorHash = "sha256-pCWM1kgk30Au9i8TflrmZXw/PJmo3tdW565BXwncsZU=";
+  vendorHash = "sha256-ee3Gvg8rvX9jelmSVHjFltZz9R+7w2B8L4gjv3GaN/g=";
+
+  composerNoPlugins = false;
 
   postInstall = ''
     chmod -R u+w $out/share
