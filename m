From: "goose121" <goose121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update to latest version
Date: Fri, 27 Jun 2025 21:28:28 +0000
Message-ID: <420636.patch.80349a0ca45d@nixpkgs.nixlore.dev>
In-Reply-To: <420636@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636/commits/80349a0ca45d0217c763e7a58fe6c8fd03ecd687
X-GitHub-Login: goose121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/ex/exfetch/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
index d364401cde24..c1f87e17d774 100644
--- a/pkgs/by-name/ex/exfetch/package.nix
+++ b/pkgs/by-name/ex/exfetch/package.nix
@@ -6,10 +6,9 @@
 
 crystal.buildCrystalPackage rec {
   pname = "exfetch";
-  version = "1.3.5";
+  version = "1.7";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Izder456";
     repo = "exfetch";
     tag = version;
