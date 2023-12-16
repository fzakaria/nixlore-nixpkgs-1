From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerd: 1.7.9 -> 1.7.11
Date: Sat, 16 Dec 2023 17:21:12 +0000
Message-ID: <274771.patch.ba704509d498@nixpkgs.nixlore.dev>
In-Reply-To: <274771@nixpkgs.nixlore.dev>
References: <274771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274771/commits/ba704509d498b2c2c18b1cce434007f4245d3ca6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/containerd/containerd/compare/v1.7.9...v1.7.11
Changelog: https://github.com/containerd/containerd/releases/tag/v1.7.11
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
(cherry picked from commit 81f4e3c78459351cb150019b6cbdb819967028ea)
---
 pkgs/applications/virtualization/containerd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
index 82e814610dce..47381e4d1a1b 100644
--- a/pkgs/applications/virtualization/containerd/default.nix
+++ b/pkgs/applications/virtualization/containerd/default.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "containerd";
-  version = "1.7.9";
+  version = "1.7.11";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "containerd";
     rev = "v${version}";
-    hash = "sha256-/kCnzOL8CJuJJglHzmev3alt8cMwTUbIiZhNft9zwps=";
+    hash = "sha256-kvBD9Qh10kRowr32zDzjpHYh2IZC6+w+nOO4joShgEE=";
   };
 
   vendorHash = null;
