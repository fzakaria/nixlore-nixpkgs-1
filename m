From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nim-2_0: 2.0.12 -> 2.0.16
Date: Tue, 22 Apr 2025 13:07:34 +0000
Message-ID: <400843.patch.47bde0c559e2@nixpkgs.nixlore.dev>
In-Reply-To: <400843@nixpkgs.nixlore.dev>
References: <400843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400843/commits/47bde0c559e244372342d466db0bb264ac6b882f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-unwrapped-2_0/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nim-unwrapped-2_0/package.nix b/pkgs/by-name/ni/nim-unwrapped-2_0/package.nix
index ab8d1dc8120a..168dacbff336 100644
--- a/pkgs/by-name/ni/nim-unwrapped-2_0/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped-2_0/package.nix
@@ -7,10 +7,10 @@
 
 nim-unwrapped-2_2.overrideAttrs (
   finalAttrs: previousAttrs: {
-    version = "2.0.12";
+    version = "2.0.16";
     src = fetchurl {
       url = "https://nim-lang.org/download/nim-${finalAttrs.version}.tar.xz";
-      hash = "sha256-xIh5ScXrjX+an1bwrrK/IUD6vwruDwWAoxnioJgVczo=";
+      hash = "sha256-sucMbAEbVQcJMJCoiH+iUncyCP0EfuOPhWLiVp5cN4o=";
     };
     patches = lib.lists.unique (
       builtins.filter (
