From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] widevine-cdm: 4.10.2830.0 -> 4.10.2891.0
Date: Fri, 09 May 2025 19:24:45 +0000
Message-ID: <405692.patch.17b4e93d31f8@nixpkgs.nixlore.dev>
In-Reply-To: <405692@nixpkgs.nixlore.dev>
References: <405692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405692/commits/17b4e93d31f848e0a6afa5546d25a3bf72c5f3ab
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5040abe52791fc093448415bf486ce353eb61a95)
---
 pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix b/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
index 07432c73527f..00c1b625c32d 100644
--- a/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
+++ b/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "widevine-cdm";
-  version = "4.10.2830.0";
+  version = "4.10.2891.0";
 
   src = fetchzip {
     url = "https://dl.google.com/widevine-cdm/${finalAttrs.version}-linux-x64.zip";
-    hash = "sha256-XDnsan1ulnIK87Owedb2s9XWLzk1K2viGGQe9LN/kcE=";
+    hash = "sha256-ZO6FmqJUnB9VEJ7caJt58ym8eB3/fDATri3iOWCULRI=";
     stripRoot = false;
   };
 
