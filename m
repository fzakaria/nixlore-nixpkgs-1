From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: 11.0-20261202 -> 11.0-20261211-hf1
Date: Sat, 12 Dec 2026 18:42:28 +0000
Message-ID: <601465.patch.56e4f08f400a@nixpkgs.nixlore.dev>
In-Reply-To: <601465@nixpkgs.nixlore.dev>
References: <601465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601465/commits/56e4f08f400a922667e54a82655e117ab4e9e30d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261211-hf1
---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index e6ffbd751d87..0baf85ccf842 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
-  version = "11.0-20261202";
+  version = "11.0-20261211-hf1";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-WvZVyWAzzeQj1Ju9VTibjq6GvkuNhQwGSVKICKeaN9I=";
+        hash = "sha256-jPFE9tRZtNf3SNGouhM85JAbDL43SH/4nOng3dw38vQ=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
