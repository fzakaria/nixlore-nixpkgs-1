From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myanon: 0.5 -> 0.6
Date: Tue, 23 Jul 2024 17:26:07 +0000
Message-ID: <329458.patch.0c22506820c7@nixpkgs.nixlore.dev>
In-Reply-To: <329458@nixpkgs.nixlore.dev>
References: <329458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329458/commits/0c22506820c7f8a1322d4e753dd8b598df780b45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myanon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/myanon/package.nix b/pkgs/by-name/my/myanon/package.nix
index c1f61dbff333..3ac096267e6d 100644
--- a/pkgs/by-name/my/myanon/package.nix
+++ b/pkgs/by-name/my/myanon/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "myanon";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "ppomes";
     repo = "myanon";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-tTGr8bTxZc75GYhpJ0uzpkPtMB3r/DXRMNqSlG+1eaA=";
+    hash = "sha256-sB6ykRywaoG2gfHOEQ9UoVn62nMciBWgCM9DhovBoe0=";
   };
 
   nativeBuildInputs = [ autoreconfHook flex bison ];
