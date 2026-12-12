From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogup: 1.11.0 -> 1.12.2
Date: Sat, 12 Dec 2026 11:50:19 +0000
Message-ID: <601284.patch.3e4da6e598a9@nixpkgs.nixlore.dev>
In-Reply-To: <601284@nixpkgs.nixlore.dev>
References: <601284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601284/commits/3e4da6e598a94e931ebe9e1aabba77e2d4954241
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gogup/package.nix b/pkgs/by-name/go/gogup/package.nix
index b20046501bd0..6c900c1e5a73 100644
--- a/pkgs/by-name/go/gogup/package.nix
+++ b/pkgs/by-name/go/gogup/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gogup";
-  version = "1.11.0";
+  version = "1.12.2";
 
   src = fetchFromGitHub {
     owner = "nao1215";
     repo = "gup";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RiKlUk+VAyX3MtOsQmMxLNzfhK10M3/X+dveBLF+OrM=";
+    hash = "sha256-qeUlhmpdpvITNcnDocHnlkoFa5GlqDGzStAVNxkZYW4=";
   };
 
   vendorHash = "sha256-Ix+wzomD6udHKJgKXbC9MSBE7mokyWkomWcvZL+6pA0=";
