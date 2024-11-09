From: "Daniel Britten" <nixpkgs@danielb.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean4: 4.10.0 -> 4.11.0
Date: Sat, 09 Nov 2024 03:06:03 +0000
Message-ID: <354669.patch.9375c298eff7@nixpkgs.nixlore.dev>
In-Reply-To: <354669@nixpkgs.nixlore.dev>
References: <354669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354669/commits/9375c298eff7781b1e3930c528dd0a105f04be2d
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index cd92e1db1985..fe94225e66f2 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.10.0";
+  version = "4.11.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lNWr84aeVpI/p/oxkNAUlUMUROGGzHAkb2D9q8BzHeA=";
+    hash = "sha256-5KIZGt4glC2rZDKDL0FiHUNVjVZAyY8iWDWQgdF/PIs=";
   };
 
   postPatch = ''
