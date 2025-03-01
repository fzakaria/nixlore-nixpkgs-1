From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spread: 0-unstable-2023-03-01 -> 0-unstable-2025-02-06
Date: Sat, 01 Mar 2025 13:33:10 +0000
Message-ID: <386093.patch.78c7bc7b3750@nixpkgs.nixlore.dev>
In-Reply-To: <386093@nixpkgs.nixlore.dev>
References: <386093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386093/commits/78c7bc7b375000a2e6a75aadc56f50b40327dd59
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spread/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spread/package.nix b/pkgs/by-name/sp/spread/package.nix
index 51fbc76bc708..bed3d7d354c7 100644
--- a/pkgs/by-name/sp/spread/package.nix
+++ b/pkgs/by-name/sp/spread/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule {
   pname = "spread";
-  version = "0-unstable-2023-03-01";
+  version = "0-unstable-2025-02-06";
 
   src = fetchFromGitHub {
     owner = "snapcore";
     repo = "spread";
-    rev = "ded9133cdbceaf01f8a1c9decf6ff9ea56e194d6";
-    hash = "sha256-uHBzVABfRCyBAGP9f+2GS49Qc8R9d1HaRr6bYPeVSU4=";
+    rev = "d6447c43754c8ca0741901e9db73d5fdb4d21c93";
+    hash = "sha256-6d7FuEzO5Ond3xjKpf5iRIp9LEV/4O5g3j/tZQEDCZg=";
   };
 
-  vendorHash = "sha256-SULAfCLtNSnuUXvA33I48hnhU0Ixq79HhADPIKYkWNU=";
+  vendorHash = "sha256-yKDz8Hz8T6D7MZAV8ePa3mVwo4jycX3uVgzxjRp2O5o=";
 
   subPackages = [ "cmd/spread" ];
 
