From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] markuplinkchecker: add maintainer anas
Date: Fri, 19 Jul 2024 21:20:27 +0000
Message-ID: <328530.patch.e76b3a92740f@nixpkgs.nixlore.dev>
In-Reply-To: <328530@nixpkgs.nixlore.dev>
References: <328530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328530/commits/e76b3a92740f72965b65e4bd968337750e9d1af1
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markuplinkchecker/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/markuplinkchecker/package.nix b/pkgs/by-name/ma/markuplinkchecker/package.nix
index 1eb74aecb562..f42ea53ff992 100644
--- a/pkgs/by-name/ma/markuplinkchecker/package.nix
+++ b/pkgs/by-name/ma/markuplinkchecker/package.nix
@@ -46,7 +46,10 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/becheran/mlc";
     changelog = "https://github.com/becheran/mlc/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ uncenter ];
+    maintainers = with lib.maintainers; [
+      uncenter
+      anas
+    ];
     mainProgram = "mlc";
   };
 }
