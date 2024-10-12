From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] mihomo-party: 1.5.2 -> 1.5.3
Date: Sat, 12 Oct 2024 16:16:58 +0000
Message-ID: <348111.patch.7b6ebb2e9a09@nixpkgs.nixlore.dev>
In-Reply-To: <348111@nixpkgs.nixlore.dev>
References: <348111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348111/commits/7b6ebb2e9a09b3174238aafd4539f4919bdeb6f2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index 6dfdb0ed2c09..bb7a624b2bb0 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 let
-  version = "1.5.2";
+  version = "1.5.3";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -25,8 +25,8 @@ let
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-Y4eacLSLfUy5mXEb69fnaQuPdmT/4semO616JJMuMxs=";
-        aarch64-linux = "sha256-6eizjF1iQ9PGIFmin5eiwtZhlVCyOSXNCHlB83gLAyU=";
+        x86_64-linux = "sha256-Y9LytewjLR3E2WnV4jb2DffAaT6BqumangmNLPjfhxY=";
+        aarch64-linux = "sha256-rY0lIqV9oTp2iYA6CwVll+HFF+aHiopJ7sfjtJdfJeg=";
       };
     in
     fetchurl {
