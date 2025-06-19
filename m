From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: 1.24.0 -> 1.24.1
Date: Thu, 19 Jun 2025 22:20:08 +0000
Message-ID: <418279.patch.5ba202b27de1@nixpkgs.nixlore.dev>
In-Reply-To: <418279@nixpkgs.nixlore.dev>
References: <418279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418279/commits/5ba202b27de1af58c7944f0bb6398995963a285f
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/go-gitea/gitea/compare/refs/tags/v1.24.0...refs/tags/v1.24.1
---
 pkgs/by-name/gi/gitea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index e7c6f0a02568..ac1ca753be8f 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -35,13 +35,13 @@ let
 in
 buildGoModule rec {
   pname = "gitea";
-  version = "1.24.0";
+  version = "1.24.1";
 
   src = fetchFromGitHub {
     owner = "go-gitea";
     repo = "gitea";
     tag = "v${gitea.version}";
-    hash = "sha256-lKeqoNL6RMjhm9egk6upbovJaWwm3r2kxi0Z9bjNxtI=";
+    hash = "sha256-cMCGmRY09tt5LQUM8htFDaPKLFyoshNRIDvgdBoihAE=";
   };
 
   proxyVendor = true;
