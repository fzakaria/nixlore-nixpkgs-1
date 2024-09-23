From: "Daniel Britten" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean4: 4.9.1 -> 4.10.0
Date: Mon, 23 Sep 2024 06:16:02 +0000
Message-ID: <343884.patch.5f7adcb34974@nixpkgs.nixlore.dev>
In-Reply-To: <343884@nixpkgs.nixlore.dev>
References: <343884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343884/commits/5f7adcb34974e473bcf59541ff70fd9226815d86
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/lean4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/lean4/default.nix b/pkgs/applications/science/logic/lean4/default.nix
index a2c33db40afd..cc05d0dbd33b 100644
--- a/pkgs/applications/science/logic/lean4/default.nix
+++ b/pkgs/applications/science/logic/lean4/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.9.1";
+  version = "4.10.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-C3N56f3mT+5f149T1BIYQil2UleAWmnRYLqUq4zcLgs=";
+    hash = "sha256-lNWr84aeVpI/p/oxkNAUlUMUROGGzHAkb2D9q8BzHeA=";
   };
 
   postPatch = ''
