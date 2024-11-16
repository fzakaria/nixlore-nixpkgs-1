From: "Saturn745" <gitcommits.8lvon@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: 0.31.1 -> 0.32.0
Date: Sat, 16 Nov 2024 16:51:14 +0000
Message-ID: <356512.patch.af8d695bc1bf@nixpkgs.nixlore.dev>
In-Reply-To: <356512@nixpkgs.nixlore.dev>
References: <356512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356512/commits/af8d695bc1bf4f09c2a40e10ccc77c3bfa7de554
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/netbirdio/netbird/compare/v0.31.1...0.32.0

Changelog: https://github.com/netbirdio/netbird/releases/tag/v0.32.0
---
 pkgs/tools/networking/netbird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
index c1b746003be7..cefee58d9726 100644
--- a/pkgs/tools/networking/netbird/default.nix
+++ b/pkgs/tools/networking/netbird/default.nix
@@ -31,13 +31,13 @@ let
 in
 buildGoModule rec {
   pname = "netbird";
-  version = "0.31.1";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "netbird";
     rev = "v${version}";
-    hash = "sha256-tSMzLnqPwbMU/3k0JnubtWJ6GtaCtewBmBzUWrDocDY=";
+    hash = "sha256-Mo3hhm/SVusz7bTszsxc5gDOXVotvVFzA6Q9RD780Jo=";
   };
 
   vendorHash = "sha256-XzJ+FzGlJpnRjDt0IDbe1i7zCEDgy0L9hE/Ltqo+SoE=";
