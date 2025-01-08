From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nph: 0.6.0 -> 0.6.1
Date: Wed, 08 Jan 2025 13:52:40 +0000
Message-ID: <372143.patch.190c2a498ee5@nixpkgs.nixlore.dev>
In-Reply-To: <372143@nixpkgs.nixlore.dev>
References: <372143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372143/commits/190c2a498ee5375026bd312fbb128fefa60e591f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/nph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/np/nph/package.nix b/pkgs/by-name/np/nph/package.nix
index 5535ce9f4085..4b40da01048a 100644
--- a/pkgs/by-name/np/nph/package.nix
+++ b/pkgs/by-name/np/nph/package.nix
@@ -12,13 +12,13 @@ let
 in
 buildNimPackage' (finalAttrs: {
   pname = "nph";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "arnetheduck";
     repo = "nph";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9t5VeGsxyytGdu7+Uv/J+x6bmeB5+eQapbyp30iPxqs=";
+    hash = "sha256-RIuggg09l7jZDg91FPrjwdoE+gCxgb7c8fEvCiwQk5U=";
   };
 
   lockFile = ./lock.json;
