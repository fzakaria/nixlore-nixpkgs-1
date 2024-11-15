From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktor-cli: 0.2.1 -> 0.3.0
Date: Fri, 15 Nov 2024 15:21:55 +0000
Message-ID: <356195.patch.2a3ed9535ee2@nixpkgs.nixlore.dev>
In-Reply-To: <356195@nixpkgs.nixlore.dev>
References: <356195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356195/commits/2a3ed9535ee25aeff536ef4c32d26160f3f49658
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktor-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kt/ktor-cli/package.nix b/pkgs/by-name/kt/ktor-cli/package.nix
index 073f9dbbf5e1..afc167cb9ad0 100644
--- a/pkgs/by-name/kt/ktor-cli/package.nix
+++ b/pkgs/by-name/kt/ktor-cli/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule rec {
   pname = "ktor-cli";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "ktorio";
     repo = "ktor-cli";
     rev = "refs/tags/${version}";
-    hash = "sha256-rIXyLqXEfbw0YR8+0N5XyntsB8H0D5DvJTneatuC48s=";
+    hash = "sha256-6KPi7CntJjzKfpOgHlGOv20ifIu+FT63dLeq+ko4jMc=";
   };
 
   subPackages = "cmd/ktor";
 
-  vendorHash = "sha256-gu/tuQPScSN0qsNd3fz/tz1ck6OGj/lupnNd/xLJxmk=";
+  vendorHash = "sha256-ITYNSq2hs0QcOZZShkwtjZVcSyGY1uCmhgoZ0l9nPP0=";
 
   ldflags = [
     "-s"
