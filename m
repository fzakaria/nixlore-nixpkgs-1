From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: 0.54.3 -> 0.54.4
Date: Sat, 25 Jan 2025 07:41:48 +0000
Message-ID: <376605.patch.f95399e25b47@nixpkgs.nixlore.dev>
In-Reply-To: <376605@nixpkgs.nixlore.dev>
References: <376605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376605/commits/f95399e25b479476b4309a7bf74f27583b475d62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index f09286b36b78..06623a388fe4 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -18,16 +18,16 @@
 
 buildGo123Module rec {
   pname = "navidrome";
-  version = "0.54.3";
+  version = "0.54.4";
 
   src = fetchFromGitHub {
     owner = "navidrome";
     repo = "navidrome";
     rev = "v${version}";
-    hash = "sha256-mOJSgX+1id8tZU8KVjWbf2LycrzdudhUV/9pxKa4yHw=";
+    hash = "sha256-/tSevbihgL6EusBfrQXwe1saAIAIwxY9L+X5aGoWmRU=";
   };
 
-  vendorHash = "sha256-LpSmSbReQ3yHFvHhN/LERWQjf72/ELTjk4qhO4lyzW0=";
+  vendorHash = "sha256-bI0iDhATvNylKnI81eeUpgsm8YqySPyinPgBbcO0y4I=";
 
   npmRoot = "ui";
 
