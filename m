From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-vi-mode: 0.12.0 -> 0.13.0
Date: Fri, 11 Dec 2026 18:29:15 +0000
Message-ID: <600949.patch.93a9b0324164@nixpkgs.nixlore.dev>
In-Reply-To: <600949@nixpkgs.nixlore.dev>
References: <600949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600949/commits/93a9b0324164a5e78328d6b05cc4b27d22fe3c17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-vi-mode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-vi-mode/package.nix b/pkgs/by-name/zs/zsh-vi-mode/package.nix
index fd97462ac115..506f29253867 100644
--- a/pkgs/by-name/zs/zsh-vi-mode/package.nix
+++ b/pkgs/by-name/zs/zsh-vi-mode/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-vi-mode";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "jeffreytse";
     repo = "zsh-vi-mode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EYr/jInRGZSDZj+QVAc9uLJdkKymx1tjuFBWgpsaCFw=";
+    hash = "sha256-ZIg6LC2q0Er5g1cqoFjxx3q6lqHDSSw0G+h6okNRrzw=";
   };
 
   __structuredAttrs = true;
