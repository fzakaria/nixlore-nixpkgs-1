From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zcfan: add luftmensch-luftmensch to maintainers
Date: Mon, 30 Dec 2024 08:33:06 +0000
Message-ID: <369327.patch.b74ffd6cbcd9@nixpkgs.nixlore.dev>
In-Reply-To: <369327@nixpkgs.nixlore.dev>
References: <369327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369327/commits/b74ffd6cbcd9edb92149277f436dd021749b8b9a
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zc/zcfan/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zc/zcfan/package.nix b/pkgs/by-name/zc/zcfan/package.nix
index cfc0efac7554..d661199e9a8f 100644
--- a/pkgs/by-name/zc/zcfan/package.nix
+++ b/pkgs/by-name/zc/zcfan/package.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/cdown/zcfan";
     changelog = "https://github.com/cdown/zcfan/tags/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kashw2 ];
+    maintainers = with lib.maintainers; [
+      luftmensch-luftmensch
+      kashw2
+    ];
     platforms = lib.platforms.linux;
   };
 })
