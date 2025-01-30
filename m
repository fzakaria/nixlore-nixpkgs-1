From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscontrol: 4.15.5 -> 4.15.6
Date: Thu, 30 Jan 2025 20:11:14 +0000
Message-ID: <378116.patch.65527d4bcdc6@nixpkgs.nixlore.dev>
In-Reply-To: <378116@nixpkgs.nixlore.dev>
References: <378116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378116/commits/65527d4bcdc633eb1a3ef43024cd8d71a22e7100
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscontrol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnscontrol/package.nix b/pkgs/by-name/dn/dnscontrol/package.nix
index 360f40d011a4..adb6d9b856fe 100644
--- a/pkgs/by-name/dn/dnscontrol/package.nix
+++ b/pkgs/by-name/dn/dnscontrol/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "dnscontrol";
-  version = "4.15.5";
+  version = "4.15.6";
 
   src = fetchFromGitHub {
     owner = "StackExchange";
     repo = "dnscontrol";
     rev = "v${version}";
-    hash = "sha256-pb2r9XBQmS1pcCV9qBzGEPLfIgMaOFLh+5oW6Wks/sc=";
+    hash = "sha256-9scBnok9mvAVmPPOGO7mwBq3C3M+V8TECRmL56v+/io=";
   };
 
-  vendorHash = "sha256-x/FxspmR89Q2yZI0sP1D9OVUFEjMlpT/0IPusy5zHuo=";
+  vendorHash = "sha256-aH3xAO85PAaEg3yHVQWrL4LJmxSTcDSTySYiP6Xfj8U=";
 
   nativeBuildInputs = [ installShellFiles ];
 
