From: "John Otwell" <john.otwell@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddclient: 3.11.2 -> 4.0.0
Date: Sun, 26 Jan 2025 17:54:59 +0000
Message-ID: <377054.patch.7a37a907450f@nixpkgs.nixlore.dev>
In-Reply-To: <377054@nixpkgs.nixlore.dev>
References: <377054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377054/commits/7a37a907450fe74b5e69151a198bfd1f1e2164b9
X-GitHub-Login: jbotwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pre-4.0 version is inconsistent with at least one API (Porkbun)
[Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 pkgs/by-name/dd/ddclient/package.nix              | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index d510c0773b6f..140db1510ef3 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -445,6 +445,8 @@
 
 - `gerbera` now has wavpack support.
 
+- `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ```{=include=} sections
diff --git a/pkgs/by-name/dd/ddclient/package.nix b/pkgs/by-name/dd/ddclient/package.nix
index 86847869864b..ff13221d3202 100644
--- a/pkgs/by-name/dd/ddclient/package.nix
+++ b/pkgs/by-name/dd/ddclient/package.nix
@@ -12,7 +12,7 @@ let
 in
 perlPackages.buildPerlPackage rec {
   pname = "ddclient";
-  version = "3.11.2";
+  version = "4.0.0";
 
   outputs = [ "out" ];
 
@@ -20,7 +20,7 @@ perlPackages.buildPerlPackage rec {
     owner = "ddclient";
     repo = "ddclient";
     rev = "v${version}";
-    sha256 = "sha256-d1G+AM28nBpMWh1QBjm78KKeOL5b5arxERYRCXohwBg=";
+    sha256 = "sha256-RCE24RKcW4EhicOTwgz5UE/gzqLxw+UNNk960vFx5Gs=";
   };
 
   postPatch = ''
