From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apprun-cli: 0.0.2 -> 0
Date: Fri, 28 Feb 2025 08:03:21 +0000
Message-ID: <385749.patch.72755d4635d7@nixpkgs.nixlore.dev>
In-Reply-To: <385749@nixpkgs.nixlore.dev>
References: <385749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385749/commits/72755d4635d743922317d6e4ad4a6a1ef23d3a82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apprun-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apprun-cli/package.nix b/pkgs/by-name/ap/apprun-cli/package.nix
index 1f2d7f5ced4e..cd7ec9d653fe 100644
--- a/pkgs/by-name/ap/apprun-cli/package.nix
+++ b/pkgs/by-name/ap/apprun-cli/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "apprun-cli";
-  version = "0.0.2";
+  version = "0";
 
   src = fetchFromGitHub {
     owner = "fujiwara";
     repo = "apprun-cli";
     tag = "v${version}";
-    hash = "sha256-SvFShjAHjIKhz/YolgmFeaAxflh3FRPEZDx57+AtXeQ=";
+    hash = "sha256-iobVUpgyNb+7YPSw1vnfBoM6K47RvmHngAxWAlRzgjA=";
   };
 
-  vendorHash = "sha256-pz97Eihc/6b2J+JuEZJQoqBkKtf1J5XbSFMQa1CJrRo=";
+  vendorHash = "sha256-WQRDkxL52RQmZn2aeE13pU4YGk8UjuZtS1lTNb53/hQ=";
 
   ldflags = [
     "-s"
