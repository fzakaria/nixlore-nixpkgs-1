From: "confusedalex" <alex@confusedalex.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wails: 2.9.1 -> 2.9.2
Date: Fri, 13 Dec 2024 21:13:53 +0000
Message-ID: <365022.patch.10894e7d6996@nixpkgs.nixlore.dev>
In-Reply-To: <365022@nixpkgs.nixlore.dev>
References: <365022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365022/commits/10894e7d6996a0fc5a9e4a320e0f31699f21babd
X-GitHub-Login: confusedalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wails/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
index 700cb90046a3..acbf96a08583 100644
--- a/pkgs/development/tools/wails/default.nix
+++ b/pkgs/development/tools/wails/default.nix
@@ -15,18 +15,18 @@
 
 buildGoModule rec {
   pname = "wails";
-  version = "2.9.1";
+  version = "2.9.2";
 
   src =
     fetchFromGitHub {
       owner = "wailsapp";
       repo = pname;
       rev = "v${version}";
-      hash = "sha256-dtfFeNK7ZfqriK4S0/+Wor1hUJv5kgnRWURVqt+RrNU=";
+      hash = "sha256-Ta7PLxy6ElJwR0yz7oMbmwYyPwduYfoSFWhvsPAJTYs=";
     }
     + "/v2";
 
-  vendorHash = "sha256-15Vo4AKmd9qOF0ea1klTlrXJOUs+IHvsNT2rw4R7ZiU=";
+  vendorHash = "sha256-nnc9+iGVJDcRstEEL9O5UU07NcG9yEQ6kMECDTS9LO8=";
 
   proxyVendor = true;
 
