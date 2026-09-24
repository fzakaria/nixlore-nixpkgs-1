From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipePackages.steampipe-plugin-azure: 1.13.0 -> 1.19.1
Date: Thu, 24 Sep 2026 12:24:29 +0000
Message-ID: <566493.patch.7a0dcf406788@nixpkgs.nixlore.dev>
In-Reply-To: <566493@nixpkgs.nixlore.dev>
References: <566493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566493/commits/7a0dcf406788d3d96105e2a77f4de8e46376fb8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../steampipe-packages/steampipe-plugin-azure/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix
index 14b7e56affca..fd1b07c5bee1 100644
--- a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix
+++ b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "steampipe-plugin-azure";
-  version = "1.13.0";
+  version = "1.19.1";
 
   src = fetchFromGitHub {
     owner = "turbot";
     repo = "steampipe-plugin-azure";
     tag = "v${version}";
-    hash = "sha256-SDyNl1AM9/C7mhaWMDTpsC7s876zat0HFs+21XuSPmo=";
+    hash = "sha256-bI9dxrL+b7L+iwsr5NxuYvTYJRb3/QmnsotSg+Ge5AQ=";
   };
 
-  vendorHash = "sha256-FVStqWc50lgaqWv+zc+V6+fIwxLnWdODXmn1Mqx0KbE=";
+  vendorHash = "sha256-BzEKdRwQQgLC0Ai0izj5J7zS66yYv0D4YcVX2Wa9djA=";
 
   ldflags = [
     "-s"
