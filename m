From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livepeer: 0.8.4 -> 0.8.5
Date: Mon, 12 May 2025 13:25:07 +0000
Message-ID: <406452.patch.53659c444719@nixpkgs.nixlore.dev>
In-Reply-To: <406452@nixpkgs.nixlore.dev>
References: <406452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406452/commits/53659c4447191ac927fe76603fb369325689192b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livepeer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index f905830802a8..304d77d35d61 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule rec {
   pname = "livepeer";
-  version = "0.8.4";
+  version = "0.8.5";
 
   proxyVendor = true;
   vendorHash = "sha256-9BxLyl8lZTKx/2Qw0NR4+1GdmD9FQPfnVU+x/RWEIvA=";
@@ -19,7 +19,7 @@ buildGoModule rec {
     owner = "livepeer";
     repo = "go-livepeer";
     tag = "v${version}";
-    hash = "sha256-slM3StvePwCyKXFmbxyZAZ4tTtLea4SMBXCojK8zrdM=";
+    hash = "sha256-GT/YMY3U17pfhAL5uiEBjSlM79dhwgkwan0xlzGbR5g=";
   };
 
   nativeBuildInputs = [
