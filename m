From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fits-cloudctl: 0.12.21 -> 0.12.22
Date: Tue, 30 Jul 2024 01:38:23 +0000
Message-ID: <330988.patch.6dabe5b0a28c@nixpkgs.nixlore.dev>
In-Reply-To: <330988@nixpkgs.nixlore.dev>
References: <330988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330988/commits/6dabe5b0a28cfaebb8a149cff657162e4c3cab73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/fits-cloudctl/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/admin/fits-cloudctl/default.nix b/pkgs/tools/admin/fits-cloudctl/default.nix
index e4c56659c733..b1c9a4a08c8d 100644
--- a/pkgs/tools/admin/fits-cloudctl/default.nix
+++ b/pkgs/tools/admin/fits-cloudctl/default.nix
@@ -5,8 +5,8 @@
 
 buildGoModule rec {
   pname = "fits-cloudctl";
-  version = "0.12.21"; # also update these 3 vars:
-  gitversion = "tags/v0.12.21-0-g0a0d89a"; # git describe --long --all
+  version = "0.12.22"; # also update these 3 vars:
+  gitversion = "tags/v0.12.22-0-g0a0d89a"; # git describe --long --all
   gitsha = "0a0d89a8";                     # git rev-parse --short=8 HEAD
   gittime = "2024-05-15T17:34:46+02:00";   # date --iso-8601=seconds
 
@@ -14,10 +14,10 @@ buildGoModule rec {
     owner = "fi-ts";
     repo = "cloudctl";
     rev = "v${version}";
-    hash = "sha256-O3wX7IW2puMg0xhOf9BUfxzCMCKHxtPJxOCpc+wY0Ao=";
+    hash = "sha256-W3gV5MRU8TTqNI1+M2Ddz6uaCFjbcAM3WlJ2SiFaiqU=";
   };
 
-  vendorHash = "sha256-YSWO7Y9qtqCWfAMnzSMOWlXezjnggMLV8xF42vgOS7s=";
+  vendorHash = "sha256-mCBSjSQuVfYLnR/MsXzSJsB2+xyKMbu+LrAI8HpHubs=";
 
   ldflags = [
     "-X github.com/metal-stack/v.Version=${version}"
