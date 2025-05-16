From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-stocks: 1.0.19 -> 1.0.20
Date: Fri, 16 May 2025 11:27:37 +0000
Message-ID: <407596.patch.6e2393ce3993@nixpkgs.nixlore.dev>
In-Reply-To: <407596@nixpkgs.nixlore.dev>
References: <407596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407596/commits/6e2393ce399310734d576cc10f9f2e53c2e8521a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-stocks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terminal-stocks/package.nix b/pkgs/by-name/te/terminal-stocks/package.nix
index 02aa044f47e3..238bdef27ef6 100644
--- a/pkgs/by-name/te/terminal-stocks/package.nix
+++ b/pkgs/by-name/te/terminal-stocks/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "terminal-stocks";
-  version = "1.0.19";
+  version = "1.0.20";
 
   src = fetchFromGitHub {
     owner = "shweshi";
     repo = "terminal-stocks";
     rev = "v${version}";
-    hash = "sha256-6eDBcQfo6M+Z31ILLM4BbiOxoTD6t4LQJxawoJFEzhg=";
+    hash = "sha256-YrdOw5le+gR8eANS57/uSGwrBfRJiLNkTR8InrEAI7o=";
   };
 
-  npmDepsHash = "sha256-0k2+vdfOUF0zV6Tl7VGXS2dNLnCHgSdI12LqvGkbv+k=";
+  npmDepsHash = "sha256-TAS7iPWXXLaDosM31WYpeXC2Gz01fucoFu7llwBHmxc=";
   dontNpmBuild = true;
 
   passthru.updateScript = nix-update-script { };
