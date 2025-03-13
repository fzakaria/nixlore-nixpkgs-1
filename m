From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grafana-alloy: 1.7.2 -> 1.7.3
Date: Thu, 13 Mar 2025 15:50:56 +0000
Message-ID: <389538.patch.d9d92e05dee4@nixpkgs.nixlore.dev>
In-Reply-To: <389538@nixpkgs.nixlore.dev>
References: <389538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389538/commits/d9d92e05dee49072580de7de576af9163fd567b3
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/alloy/releases/tag/v1.7.3

diff: https://github.com/grafana/alloy/compare/v1.7.2...v1.7.3
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 41528ca82401..e3ebda03d338 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -17,17 +17,17 @@
 
 buildGoModule rec {
   pname = "grafana-alloy";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "alloy";
     tag = "v${version}";
-    hash = "sha256-P97kT14oVvi4IZIfzGfC0ZIuX50EOnFeYyq4F9ZEAg4=";
+    hash = "sha256-m8QJ0UWotPIa4wQ1JUzFFV4BtFuhh4Y+j2WWi2yE3ik=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-S6U9wVsNTpqeniQ7Nmg6ImLDHBHxZk2hVMkzANVApB8=";
+  vendorHash = "sha256-rZcqCcb++A8HYLVcGVWQ61fEXAqF0GXbTze/GGsF5bA=";
 
   nativeBuildInputs = [
     fixup-yarn-lock
