From: "Harvey Doveton" <harv@ekto.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Updated version 13.2 -> 13.6. To fix https://github.com/NixOS/nixpkgs/issues/397637
Date: Thu, 01 May 2025 18:32:32 +0000
Message-ID: <403387.patch.46370da6657d@nixpkgs.nixlore.dev>
In-Reply-To: <403387@nixpkgs.nixlore.dev>
References: <403387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403387/commits/46370da6657d8d3bd00f907f0270bdf223f8eb0c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/technitium-dns-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
index 60b6090621e4..0e16bb9a860b 100644
--- a/pkgs/by-name/te/technitium-dns-server/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server/package.nix
@@ -9,13 +9,13 @@
 }:
 buildDotnetModule rec {
   pname = "technitium-dns-server";
-  version = "13.2";
+  version = "13.6";
 
   src = fetchFromGitHub {
     owner = "TechnitiumSoftware";
     repo = "DnsServer";
     tag = "v${version}";
-    hash = "sha256-oxLMBs+XkzvlfSst6ZD56ZIgiXwm0Px8Tn3Trdd/6H8=";
+    hash = "sha256-2OSuLGWdaiiPxyW0Uvq736wHKa7S3CHv79cmZZ86GRE=";
     name = "${pname}-${version}";
   };
 
