From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] parabolic: cleanup string interpolation
Date: Fri, 31 Jan 2025 20:44:05 +0000
Message-ID: <378350.patch.40e2d8c24ed0@nixpkgs.nixlore.dev>
In-Reply-To: <378350@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350/commits/40e2d8c24ed0c26ad547d9274b6e7eb98eb27d77
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parabolic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
index 308f508604d9..093e8f024ba2 100644
--- a/pkgs/by-name/pa/parabolic/package.nix
+++ b/pkgs/by-name/pa/parabolic/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "NickvisionApps";
     repo = "Parabolic";
-    tag = "${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-B8/e5urhy5tAgHNd/PR3HlNQd0M0CxgC56nArFGlQ9c=";
   };
 
