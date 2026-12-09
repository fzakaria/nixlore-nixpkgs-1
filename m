From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/35] cosmic-app-library: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:22 +0000
Message-ID: <599787.patch.d87c682c321b@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/d87c682c321b149b364ed94eeec2d88e1d3474bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112022.zf02s-LME8mDOed1TcjzJAM5NYlUK4-xlQkjLcO7M8s@z>

Diff: https://github.com/pop-os/cosmic-app-library/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit f2bfcd46128bfab6fc903dcb6d0c8829c23810f9)
---
 pkgs/by-name/co/cosmic-app-library/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-app-library/package.nix b/pkgs/by-name/co/cosmic-app-library/package.nix
index fc18fba012b0..f9bf517a6c5f 100644
--- a/pkgs/by-name/co/cosmic-app-library/package.nix
+++ b/pkgs/by-name/co/cosmic-app-library/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-app-library";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-app-library";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-XJotLnVsFrNTYniKh1xf4dmIaW+/qdy0Fpi2+gVr01U=";
+    hash = "sha256-al20HF9048OZ9hAGNKwsV91jgw8E/6tXGt1+63jGGCI=";
   };
 
-  cargoHash = "sha256-6W1jlSmzGPjcbQJYMkFKxFtDpXZUT2Hp1pCZ7lLjSeU=";
+  cargoHash = "sha256-TGpArjx+gOIXAC36PrS8acrFtRwqJHB6EWzxFOnMElc=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
