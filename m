From: "iivusly" <iivusly@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] halloy: add myself as maintainer
Date: Sat, 29 Jun 2024 09:21:33 +0000
Message-ID: <323329.patch.13b61aee3bce@nixpkgs.nixlore.dev>
In-Reply-To: <323329@nixpkgs.nixlore.dev>
References: <323329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323329/commits/13b61aee3bced9ba539b231cd9f9ae352e72a920
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halloy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 4b752d74e2a7..414d82a547a8 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -122,7 +122,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/squidowl/halloy";
     changelog = "https://github.com/squidowl/halloy/blob/${version}/CHANGELOG.md";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ fab ];
+    maintainers = with maintainers; [ fab iivusly ];
     mainProgram = "halloy";
   };
 }
