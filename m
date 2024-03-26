From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] payme: 1.2.0 -> 1.2.1
Date: Tue, 26 Mar 2024 14:33:50 +0000
Message-ID: <299210.patch.08189b240dc1@nixpkgs.nixlore.dev>
In-Reply-To: <299210@nixpkgs.nixlore.dev>
References: <299210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299210/commits/08189b240dc18edda2672d42a52c2efe817600bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/payme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/payme/package.nix b/pkgs/by-name/pa/payme/package.nix
index 5465274e1863..389d7e5fd5e0 100644
--- a/pkgs/by-name/pa/payme/package.nix
+++ b/pkgs/by-name/pa/payme/package.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "payme";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
     repo = "payme";
     rev = "v${version}";
-    hash = "sha256-2gZgmYgLaJQRQ+3VOUDnMm5QBjfKyxyutVf9NrbGO3g=";
+    hash = "sha256-kHe+RbPN1WGZ5xL6jhkKs7dBXgHLyMhagoR3oClSjvE=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
