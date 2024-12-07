From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nhost-cli: 1.27.1 -> 1.28.1
Date: Sat, 07 Dec 2024 15:52:32 +0000
Message-ID: <362856.patch.f05c2b5b9b74@nixpkgs.nixlore.dev>
In-Reply-To: <362856@nixpkgs.nixlore.dev>
References: <362856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362856/commits/f05c2b5b9b7456ed3fab675779418e7d23d3b546
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nhost/cli/compare/refs/tags/v1.27.1...v1.28.1

Changelog: https://github.com/nhost/cli/releases/tag/v1.28.1
---
 pkgs/by-name/nh/nhost-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nh/nhost-cli/package.nix b/pkgs/by-name/nh/nhost-cli/package.nix
index 213a22828c82..37a0cfd47483 100644
--- a/pkgs/by-name/nh/nhost-cli/package.nix
+++ b/pkgs/by-name/nh/nhost-cli/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "nhost-cli";
-  version = "1.27.1";
+  version = "1.28.1";
 
   src = fetchFromGitHub {
     owner = "nhost";
     repo = "cli";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-31YkO0zvAp470pQQKapkwXnk6uDmzIZlLMQVsPhGaZ4=";
+    tag = "v${version}";
+    hash = "sha256-bktz8ummBML8y//KnAQsOzwX+OO3ntiUkw8RG3PnGXg=";
   };
 
   vendorHash = null;
