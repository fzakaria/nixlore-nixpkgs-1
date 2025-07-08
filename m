From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnspec: 11.61.0 -> 11.62.1
Date: Tue, 08 Jul 2025 19:23:53 +0000
Message-ID: <423585.patch.95afb18e6856@nixpkgs.nixlore.dev>
In-Reply-To: <423585@nixpkgs.nixlore.dev>
References: <423585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423585/commits/95afb18e68567911e526e627aaed8ee46d8ffc39
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mondoohq/cnspec/compare/refs/tags/v11.61.0...refs/tags/v11.62.1

Changelog: https://github.com/mondoohq/cnspec/releases/tag/v11.62.1
---
 pkgs/by-name/cn/cnspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
index 03a08bbc6e75..1e55f5cb5f7f 100644
--- a/pkgs/by-name/cn/cnspec/package.nix
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule rec {
   pname = "cnspec";
-  version = "11.61.0";
+  version = "11.62.1";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${version}";
-    hash = "sha256-34dbAWpxQkvo4fwHAu9f5e8IQJ7wwgdnqI9NApkHi3A=";
+    hash = "sha256-j31vx0ciyursGB9Ty0AStCbgSCBTyRkPPhCOiF+aTxs=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-dK1j9RRW7AYGvaO0saz8ZS//p/EJvIixOy/j8vSTtrY=";
+  vendorHash = "sha256-qca0zdPkRQD+9QA6uz3Kl7UfVii+QOwlyz+SnORXd18=";
 
   subPackages = [ "apps/cnspec" ];
 
