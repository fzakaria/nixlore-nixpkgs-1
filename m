From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: 2025.4.0 -> 2025.4.2
Date: Fri, 02 May 2025 13:49:19 +0000
Message-ID: <403635.patch.f92509bb6c70@nixpkgs.nixlore.dev>
In-Reply-To: <403635@nixpkgs.nixlore.dev>
References: <403635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403635/commits/f92509bb6c702837864222a2af7911fa66b9c5a1
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflared/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
index 6099d7ac2d46..6c21ba8fc64e 100644
--- a/pkgs/by-name/cl/cloudflared/package.nix
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "cloudflared";
-  version = "2025.4.0";
+  version = "2025.4.2";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cloudflared";
     tag = version;
-    hash = "sha256-PKF7wP/ueLLhV8k3nMUm/c5fkg+7CwRf1oLnx0qbcA0=";
+    sha256 = "sha256-JhXmfLpzngqCRrIyalUakaJQfUrMl1DGFOIcun/AdFU=";
   };
 
   vendorHash = null;
