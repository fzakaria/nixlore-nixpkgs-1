From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitrise: 3.5.0 -> 3.6.0
Date: Fri, 11 Dec 2026 20:45:02 +0000
Message-ID: <601022.patch.4635999df16b@nixpkgs.nixlore.dev>
In-Reply-To: <601022@nixpkgs.nixlore.dev>
References: <601022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601022/commits/4635999df16bec64fc84c8500a93097df005048e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitrise/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
index cf000f32d2d1..345531ae30c1 100644
--- a/pkgs/by-name/bi/bitrise/package.nix
+++ b/pkgs/by-name/bi/bitrise/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "bitrise";
-  version = "3.5.0";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = "bitrise-io";
     repo = "bitrise";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nLMg7WwSmX55cvPKCMJfJNXEvWiKWSE+b3/jxDXVee8=";
+    hash = "sha256-8GC3xZaVHNviz1IvBdqxKQUWcM4QMzHqdrvH0sicE4Y=";
   };
 
   # many tests rely on writable $HOME/.bitrise and require network access
