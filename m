From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dependabot-cli: Sort attribute arguments
Date: Wed, 06 Nov 2024 21:11:22 +0000
Message-ID: <354085.patch.aa7a5c7e7e19@nixpkgs.nixlore.dev>
In-Reply-To: <354085@nixpkgs.nixlore.dev>
References: <354085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354085/commits/aa7a5c7e7e193ce39889e84b0ba7b9ad22ff2b30
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dependabot-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/dependabot-cli/package.nix b/pkgs/by-name/de/dependabot-cli/package.nix
index 193d5964df24..38004fe0a502 100644
--- a/pkgs/by-name/de/dependabot-cli/package.nix
+++ b/pkgs/by-name/de/dependabot-cli/package.nix
@@ -1,12 +1,12 @@
 {
   buildGoModule,
   dependabot-cli,
+  dockerTools,
   fetchFromGitHub,
   installShellFiles,
   lib,
-  testers,
-  dockerTools,
   makeWrapper,
+  testers,
 }:
 let
   pname = "dependabot-cli";
