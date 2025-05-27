From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeekstd: 0.2.3 -> 0.4.0-lib
Date: Tue, 27 May 2025 18:39:09 +0000
Message-ID: <411495.patch.0b151394a692@nixpkgs.nixlore.dev>
In-Reply-To: <411495@nixpkgs.nixlore.dev>
References: <411495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411495/commits/0b151394a69207849ce6f160f4bb142b42659593
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeekstd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
index 424954b4823c..5b4f1f83e299 100644
--- a/pkgs/by-name/ze/zeekstd/package.nix
+++ b/pkgs/by-name/ze/zeekstd/package.nix
@@ -5,17 +5,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zeekstd";
-  version = "0.2.3";
+  version = "0.4.0-lib";
 
   src = fetchFromGitHub {
     owner = "rorosen";
     repo = "zeekstd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-URQ8UiCy8qnm0VM55BqPgIthR4AIyRk+fgowAFxvXwM=";
+    hash = "sha256-+WOTMZwsTTkwgSCP1IOPTo/dl6ceC7Jg6bMT8kNrRwI=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-lS4RQuwvY6bRpsev7RI3XWBPbrdek5im/rkzP+Cmgpc=";
+  cargoHash = "sha256-iAj3QxJbclh7yhI4A0WmxcnZGy4p/3C5G3z+HelJr7g=";
 
   meta = {
     description = "CLI tool that works with the zstd seekable format";
