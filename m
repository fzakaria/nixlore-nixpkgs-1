From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-wineland-wow64-bin: 11.0-20261202 -> 11.0-20261211-hf1
Date: Sat, 12 Dec 2026 18:42:29 +0000
Message-ID: <601465.patch.ee01a1d0a28a@nixpkgs.nixlore.dev>
In-Reply-To: <601465@nixpkgs.nixlore.dev>
References: <601465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601465/commits/ee01a1d0a28a11da5cd21df2d1b8ef0b630a8aa9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261211-hf1
---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index a6c0bade33a7..71117597cfd7 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
-  version = "11.0-20261202";
+  version = "11.0-20261211-hf1";
 
   steamDisplayName = "Proton-Wineland-wow64";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_wow64.tar.xz";
-        hash = "sha256-60Y5A3cx0pAjq+XGvklw9GM2WFM8FU2HPvrwUCc/utM=";
+        hash = "sha256-ZZJQa2/XxUZvMWBRRITtSvbdLk40tA6MhiENRaGU9Do=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_wow64";
