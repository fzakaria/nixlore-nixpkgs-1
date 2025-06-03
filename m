From: "Joshua Dong" <jdong42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update flyctl package.nix
Date: Tue, 03 Jun 2025 00:52:06 +0000
Message-ID: <413433.patch.bf4e497558d3@nixpkgs.nixlore.dev>
In-Reply-To: <413433@nixpkgs.nixlore.dev>
References: <413433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413433/commits/bf4e497558d365f9a749972963e09e0f6b7e4e71
X-GitHub-Login: JDongian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.3.85 -> v0.3.137
---
 pkgs/by-name/fl/flyctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 4ce896b85973..11c01d9fdccd 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.3.85";
+  version = "0.3.137";
 
   src = fetchFromGitHub {
     owner = "superfly";
