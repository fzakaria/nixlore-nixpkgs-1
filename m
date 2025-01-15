From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpris-timer: 2.0.3 -> 2.0.5
Date: Wed, 15 Jan 2025 20:25:25 +0000
Message-ID: <374135.patch.ab9de86b77e4@nixpkgs.nixlore.dev>
In-Reply-To: <374135@nixpkgs.nixlore.dev>
References: <374135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374135/commits/ab9de86b77e4c0666d0098edcee7227f6716500c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/efogdev/mpris-timer/compare/2.0.3...2.0.5

Changelog: https://github.com/efogdev/mpris-timer/releases/tag/2.0.5
(cherry picked from commit 4bd7ffca9b3b3bf3dd81c8c4a01d31dfc03e6ada)
---
 pkgs/by-name/mp/mpris-timer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
index 344e35552141..e957925af3a8 100644
--- a/pkgs/by-name/mp/mpris-timer/package.nix
+++ b/pkgs/by-name/mp/mpris-timer/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule rec {
   pname = "mpris-timer";
-  version = "2.0.3";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "efogdev";
     repo = "mpris-timer";
-    rev = "refs/tags/${version}";
-    hash = "sha256-N2F7eTNDHL9ABIq6ExjIj7uhYBkrRXDAeKwy1f4arYE=";
+    tag = version;
+    hash = "sha256-LNaf+nTQHpHOvUXdNzKexXGa0petWp+26UeLqfmjpZw=";
   };
 
-  vendorHash = "sha256-BYOmlV3x+SXMOyAfBktVThG4vog0mWSsIU2caOFYc5A=";
+  vendorHash = "sha256-vCzQiQsljNyI7nBYvq+C/dv0T186Lsj7rOq5xHMs3c0=";
 
   strictDeps = true;
 
