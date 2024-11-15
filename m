From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanata: 1.7.0-prerelease-1 -> 1.7.0
Date: Fri, 15 Nov 2024 05:53:05 +0000
Message-ID: <356078.patch.719cc9e74205@nixpkgs.nixlore.dev>
In-Reply-To: <356078@nixpkgs.nixlore.dev>
References: <356078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356078/commits/719cc9e74205337af0c0f0dd74e85efb40d909d3
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jtroo/kanata/compare/v1.7.0-prerelease-1...v1.7.0
---
 nixos/doc/manual/release-notes/rl-2505.section.md | 5 ++++-
 pkgs/by-name/ka/kanata/package.nix                | 6 +++---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index e927a3aa07ae..d1ae83c5b52f 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -12,7 +12,10 @@
 
 ## Backward Incompatibilities {#sec-release-25.05-incompatibilities}
 
-- Create the first release note entry in this section!
+- `kanata` was updated to v1.7.0, which introduces several breaking changes.
+  See the release notes of
+  [v1.7.0](https://github.com/jtroo/kanata/releases/tag/v1.7.0)
+  for more information.
 
 ## Other Notable Changes {#sec-release-25.05-notable-changes}
 
diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
index f4b0cbbb629a..e18019c45cb0 100644
--- a/pkgs/by-name/ka/kanata/package.nix
+++ b/pkgs/by-name/ka/kanata/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "kanata";
-  version = "1.7.0-prerelease-1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "jtroo";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-eDeGVmh1gI/DhiP6gxJyGH9G9LNH1NHW0+DNuOPUnBY=";
+    sha256 = "sha256-cG9so0x0y8CbTxLOxSQwn5vG72KxHJzzTIH4lQA4MvE=";
   };
 
-  cargoHash = "sha256-Om9Thyr10wc39J6adSWgmXtvjckaEW0z68sWxUqa4wc=";
+  cargoHash = "sha256-QQrFUJ24Qnrx8+7+h9riycXZSQUdH1sXMhpDzU9AXiI=";
 
   # the dependency native-windows-gui contains both README.md and readme.md,
   # which causes a hash mismatch on systems with a case-insensitive filesystem
