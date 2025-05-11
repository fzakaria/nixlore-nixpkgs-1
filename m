From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tar2ext4: 0.12.8 -> 0.13.0
Date: Sun, 11 May 2025 06:57:51 +0000
Message-ID: <406086.patch.f6ee538301ca@nixpkgs.nixlore.dev>
In-Reply-To: <406086@nixpkgs.nixlore.dev>
References: <406086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406086/commits/f6ee538301cad5a9a67ad3267485654a0a7e6ff9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tar2ext4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tar2ext4/package.nix b/pkgs/by-name/ta/tar2ext4/package.nix
index c33f25412231..7ca56319f4f4 100644
--- a/pkgs/by-name/ta/tar2ext4/package.nix
+++ b/pkgs/by-name/ta/tar2ext4/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "tar2ext4";
-  version = "0.12.8";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "hcsshim";
     rev = "v${version}";
-    sha256 = "sha256-20+y7wFV3HxkrS1qHNq2neIc826HU5AXzuqqS7Ll2gg=";
+    sha256 = "sha256-/ImyicXRBGclnUEpqygNYhknFYJmRqBqKkz/gNxVLWQ=";
   };
 
   sourceRoot = "${src.name}/cmd/tar2ext4";
