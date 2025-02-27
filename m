From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] albert: 0.27.1 -> 0.27.2
Date: Thu, 27 Feb 2025 21:58:06 +0000
Message-ID: <385648.patch.e345b20194e9@nixpkgs.nixlore.dev>
In-Reply-To: <385648@nixpkgs.nixlore.dev>
References: <385648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385648/commits/e345b20194e9274dd43153aff1a705e4f7e1e6ec
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/albert/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/albert/package.nix b/pkgs/by-name/al/albert/package.nix
index beaa654dd41a..983623456a43 100644
--- a/pkgs/by-name/al/albert/package.nix
+++ b/pkgs/by-name/al/albert/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "albert";
-  version = "0.27.1";
+  version = "0.27.2";
 
   src = fetchFromGitHub {
     owner = "albertlauncher";
     repo = "albert";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6jjMCaCViVhcQxEJFqOnm0NuqEh+Bgw5rSUKQuVx/lo=";
+    hash = "sha256-pG0MpliBfcadQRrRUMndpcVUzBaXIWhUVHqBvrKXvZA=";
     fetchSubmodules = true;
   };
 
