From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] albert: 0.26.13 -> 0.27.1
Date: Thu, 27 Feb 2025 21:58:05 +0000
Message-ID: <385648.patch.6f5e3f0d63d6@nixpkgs.nixlore.dev>
In-Reply-To: <385648@nixpkgs.nixlore.dev>
References: <385648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385648/commits/6f5e3f0d63d6f87289c8646456206232302a3258
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/albert/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/albert/package.nix b/pkgs/by-name/al/albert/package.nix
index ea79bdd0c6ba..beaa654dd41a 100644
--- a/pkgs/by-name/al/albert/package.nix
+++ b/pkgs/by-name/al/albert/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "albert";
-  version = "0.26.13";
+  version = "0.27.1";
 
   src = fetchFromGitHub {
     owner = "albertlauncher";
     repo = "albert";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-p/8kCj9dN9x7gEvXnHGABL9Ab5zUJP5jI2L6AvCT8Qs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6jjMCaCViVhcQxEJFqOnm0NuqEh+Bgw5rSUKQuVx/lo=";
     fetchSubmodules = true;
   };
 
