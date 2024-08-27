From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gpt4all: add titaniumtown as maintainer
Date: Tue, 27 Aug 2024 17:02:40 +0000
Message-ID: <337747.patch.abcf14644a7a@nixpkgs.nixlore.dev>
In-Reply-To: <337747@nixpkgs.nixlore.dev>
References: <337747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337747/commits/abcf14644a7adcf069619aa7404fad05a33beb25
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt4all/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
index 5f56d7fe34d2..893e3594bc50 100644
--- a/pkgs/by-name/gp/gpt4all/package.nix
+++ b/pkgs/by-name/gp/gpt4all/package.nix
@@ -88,6 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/nomic-ai/gpt4all";
     license = lib.licenses.mit;
     mainProgram = "gpt4all";
-    maintainers = with lib.maintainers; [ polygon ];
+    maintainers = with lib.maintainers; [ polygon titaniumtown ];
   };
 })
