From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-away: 0.6.0 -> 0.7.0
Date: Mon, 12 May 2025 23:35:15 +0000
Message-ID: <406612.patch.4b5390da615c@nixpkgs.nixlore.dev>
In-Reply-To: <406612@nixpkgs.nixlore.dev>
References: <406612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406612/commits/4b5390da615c29ce858a24ed78a1daed30e4f1f1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.gammaspectra.live/git/go-away/releases/tag/v0.7.0
---
 pkgs/by-name/go/go-away/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-away/package.nix b/pkgs/by-name/go/go-away/package.nix
index 1635ce9ef6f0..f749695c73ed 100644
--- a/pkgs/by-name/go/go-away/package.nix
+++ b/pkgs/by-name/go/go-away/package.nix
@@ -14,17 +14,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-away";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitea {
     domain = "git.gammaspectra.live";
     owner = "git";
     repo = "go-away";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-txHS7KljO7t/VoRonsELPo8cELxpaDmQmD24Ta+kPMw=";
+    hash = "sha256-5rcuR3ke+BSgYJQbJhqQmDgjrtj6jt1Q18eLkRpp8wE=";
   };
 
-  vendorHash = "sha256-bSIG7m7f/dexJeGbvCLSGCWZNEXXqrUdI1ArZuOBoeA=";
+  vendorHash = "sha256-DOAJrQlh+5gfxKIBbf5rEYt+hZ0luNkX4MxtwNoLiKo=";
 
   nativeBuildInputs = [
     # build-compress.sh
