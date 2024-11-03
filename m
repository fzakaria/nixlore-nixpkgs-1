From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weblate: fix build
Date: Sun, 03 Nov 2024 20:27:53 +0000
Message-ID: <353487.patch.044e6e833b66@nixpkgs.nixlore.dev>
In-Reply-To: <353487@nixpkgs.nixlore.dev>
References: <353487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353487/commits/044e6e833b66cf7b7753977df57e2cd6570caaee
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 88133c882c42..ec952498d215 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -49,6 +49,8 @@ python.pkgs.buildPythonApplication rec {
     "qrcode"
     # https://github.com/WeblateOrg/weblate/commit/1cf2a423b20fcd2dde18a43277311334e38208e7
     "rapidfuzz"
+    # https://github.com/WeblateOrg/weblate/commit/3e34566fd7c151e1983586586bd7651cefe79585
+    "redis"
   ];
 
   patches = [
