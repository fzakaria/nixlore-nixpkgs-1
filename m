From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ginkgo: 2.35.0 -> 2.36.0
Date: Sat, 12 Dec 2026 11:50:32 +0000
Message-ID: <601285.patch.419317abf9dc@nixpkgs.nixlore.dev>
In-Reply-To: <601285@nixpkgs.nixlore.dev>
References: <601285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601285/commits/419317abf9dc3c84da9e45122f1d9c0b595ceef6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/ginkgo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/ginkgo/package.nix b/pkgs/by-name/gi/ginkgo/package.nix
index c9b2e4c84791..389e971d4c9a 100644
--- a/pkgs/by-name/gi/ginkgo/package.nix
+++ b/pkgs/by-name/gi/ginkgo/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "ginkgo";
-  version = "2.35.0";
+  version = "2.36.0";
 
   src = fetchFromGitHub {
     owner = "onsi";
     repo = "ginkgo";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-gdI1LUSRASwr2Ad/BOkrfWvceCTBjvprLKp8gLNCAPw=";
+    sha256 = "sha256-JYhdgI9Z/sdBf1Y/2qNHO3+megRYHXIf8zjM3E/4hnY=";
   };
-  vendorHash = "sha256-lj8b9f5q9hbPML7uLca74lTCadNOCtGIDmvP+CUwJx4=";
+  vendorHash = "sha256-3O1B4suAk4tq4D6r2qI9IkiaITd0PvVBj78xrbIDHZ8=";
 
   # integration tests expect more file changes
   # types tests are missing CodeLocation
