From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rops: 0.1.4 -> 0.1.5
Date: Sat, 10 May 2025 00:02:40 +0000
Message-ID: <405729.patch.1a13182fb987@nixpkgs.nixlore.dev>
In-Reply-To: <405729@nixpkgs.nixlore.dev>
References: <405729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405729/commits/1a13182fb9872f2e5e593bcd253222c962ecf8f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rops/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rops/package.nix b/pkgs/by-name/ro/rops/package.nix
index 1e3e599ababf..c9329526804f 100644
--- a/pkgs/by-name/ro/rops/package.nix
+++ b/pkgs/by-name/ro/rops/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rops";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "gibbz00";
     repo = "rops";
     tag = version;
-    hash = "sha256-532rV7ISNy8vbqq8yW9FdIqj5Ei/HJKZoEocM7Vwvg8=";
+    hash = "sha256-wwZ/4yOB4pE6lZgX8ytCC3plMYt6kxOakQoLy8SWN+k=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-HVYMC6NgkK5FPFetvxRUOHZ/Pn2uMYlF1VQJQXpNh9g=";
+  cargoHash = "sha256-sKPVdvMoQ2nV29rjau/6YpO1zpAQOuZhouPCvDf2goc=";
 
   # will true when tests is fixed from source.
   doCheck = false;
