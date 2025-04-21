From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lon: add myself (nikstur) as maintainer
Date: Mon, 21 Apr 2025 20:08:14 +0000
Message-ID: <400615.patch.9dc10e198f63@nixpkgs.nixlore.dev>
In-Reply-To: <400615@nixpkgs.nixlore.dev>
References: <400615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400615/commits/9dc10e198f63d643d2888f385859adcf8b297fa8
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lon/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/lon/package.nix b/pkgs/by-name/lo/lon/package.nix
index f2d36d41f957..9bf790e13515 100644
--- a/pkgs/by-name/lo/lon/package.nix
+++ b/pkgs/by-name/lo/lon/package.nix
@@ -23,7 +23,10 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Lock & update Nix dependencies";
     homepage = "https://github.com/nikstur/lon";
-    maintainers = with lib.maintainers; [ ma27 ];
+    maintainers = with lib.maintainers; [
+      ma27
+      nikstur
+    ];
     license = lib.licenses.mit;
     mainProgram = "lon";
   };
