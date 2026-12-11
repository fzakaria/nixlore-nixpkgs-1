From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argonaut: 2.20.0 -> 2.20.1
Date: Fri, 11 Dec 2026 21:36:55 +0000
Message-ID: <601033.patch.3dea69246e5a@nixpkgs.nixlore.dev>
In-Reply-To: <601033@nixpkgs.nixlore.dev>
References: <601033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601033/commits/3dea69246e5a2e0fc3519123da68ddecd7d44db9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argonaut/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
index 7902e628ba75..2c9148a65ea1 100644
--- a/pkgs/by-name/ar/argonaut/package.nix
+++ b/pkgs/by-name/ar/argonaut/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "argonaut";
-  version = "2.20.0";
+  version = "2.20.1";
 
   src = fetchFromGitHub {
     owner = "darksworm";
     repo = "argonaut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RW3GoIwlySQixarsFy5jVejzl7WP7oB9lRmH+OD6SAQ=";
+    hash = "sha256-8RZwcxfJX/KMJKsqC5OQljRc9wGjO9OqxHsXuB6iqw0=";
   };
 
-  vendorHash = "sha256-b9Xq7CTEvdwtNtgF9PRKp2HkVNzxm6z+yCmH5ny9Hfc=";
+  vendorHash = "sha256-vy/7tU3yUy+Sl/+BgheIXV1wjMbL3ksqCie62XcPly8=";
   proxyVendor = true;
   subPackages = [ "cmd/app" ];
   ldflags = [
