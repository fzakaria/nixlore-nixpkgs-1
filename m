From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] WIP: more backtrace
Date: Mon, 10 Feb 2025 18:10:46 +0000
Message-ID: <380960.patch.a95cb00e1a64@nixpkgs.nixlore.dev>
In-Reply-To: <380960@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960/commits/a95cb00e1a64a94711842654787abd0ca38abbf4
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index b54302b2f106..62ee416d11fc 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -15,13 +15,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sequoia-sq";
-  version = "4693a2d74bc4f2b7c223beab3118a7db006db979";
+  version = "aed58003b081dadf660642a62a8dcf708967aeca";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-sq";
     rev = "${version}";
-    hash = "sha256-gBrslfaOM6eyq8Z6wBdYI+n7VFeJ/IN+3on3dtvcMCU=";
+    hash = "sha256-IBA2POfM7BMOxjUU0oIN5B/o3b0/z7kuEjpu+DwJyFk=";
   };
 
   useFetchCargoVendor = true;
