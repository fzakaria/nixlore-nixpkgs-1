From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aaaaxy: 1.5.250 -> 1.5.256
Date: Sun, 19 Jan 2025 10:01:10 +0000
Message-ID: <374994.patch.cc26c8d852e6@nixpkgs.nixlore.dev>
In-Reply-To: <374994@nixpkgs.nixlore.dev>
References: <374994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374994/commits/cc26c8d852e641a2b941ef2ee0bda54662bd803e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aaaaxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index 9fa7b2e238de..2c61f1d711f1 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -21,13 +21,13 @@
 
 buildGoModule rec {
   pname = "aaaaxy";
-  version = "1.5.250";
+  version = "1.5.256";
 
   src = fetchFromGitHub {
     owner = "divVerent";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-+avaHICyaNbNCaOWb+AgpEq4SONacFJ//AZx+2Aa7SY=";
+    hash = "sha256-wK0ZVJGTRp4m7nALfLzJE51juqBo8GmlK8BIQeb20ls=";
     fetchSubmodules = true;
   };
 
