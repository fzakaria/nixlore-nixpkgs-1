From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proton-wineland-bin: 11.0-20261202 -> 11.0-20261211-hf1
Date: Sat, 12 Dec 2026 18:42:27 +0000
Message-ID: <601465.patch.b25201700b81@nixpkgs.nixlore.dev>
In-Reply-To: <601465@nixpkgs.nixlore.dev>
References: <601465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601465/commits/b25201700b81f24042ae8b902efacc618f2523b0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261211-hf1
---
 pkgs/by-name/pr/proton-wineland-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
index 3d044239e910..b42ac2ba5c3c 100644
--- a/pkgs/by-name/pr/proton-wineland-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-bin";
-  version = "11.0-20261202";
+  version = "11.0-20261211-hf1";
 
   steamDisplayName = "Proton-Wineland";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-M0up0Ubc2tazuGRKIU9b65H0sRsUYqODvHksu8hYU1s=";
+        hash = "sha256-l7YCHLLmiym+VlLHQoY0+QA2vNnaZHUFg/E6BqPIzx8=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64";
