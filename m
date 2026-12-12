From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-language-server: 0.18.8 -> 0.19.0
Date: Sat, 12 Dec 2026 18:38:46 +0000
Message-ID: <601464.patch.7d0026519ee0@nixpkgs.nixlore.dev>
In-Reply-To: <601464@nixpkgs.nixlore.dev>
References: <601464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601464/commits/7d0026519ee0132c37c51663181ee4f2e4bd9764
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svelte-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-language-server/package.nix b/pkgs/by-name/sv/svelte-language-server/package.nix
index 41be56538766..4bd1c942a958 100644
--- a/pkgs/by-name/sv/svelte-language-server/package.nix
+++ b/pkgs/by-name/sv/svelte-language-server/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-language-server";
-  version = "0.18.8";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
     tag = "svelte-language-server@${finalAttrs.version}";
-    hash = "sha256-acqwp1WZ//ydZnA8tIn3e0upLsd8pkiGM2bKREUobsI=";
+    hash = "sha256-8u6gmWLXOCCG1VJ8ywtnFEzBKr5xvzIlktFy9GFFjyw=";
   };
 
   pnpmWorkspaces = [ "svelte-language-server..." ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-/sEHGim4bSlg77qUeOFAPbTjH88gncTXuMcJBABLwdM=";
+    hash = "sha256-NhtLRDoUWsKMpb7nVun4blGkbWfMOzOe/c8hdzobAdM=";
   };
 
   nativeBuildInputs = [
