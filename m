From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steel: 0.6.0-unstable-2025-02-27 -> 0.6.0-unstable-2025-03-17
Date: Tue, 18 Mar 2025 05:32:41 +0000
Message-ID: <390859.patch.f2505a1c94bb@nixpkgs.nixlore.dev>
In-Reply-To: <390859@nixpkgs.nixlore.dev>
References: <390859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390859/commits/f2505a1c94bb2bdf9be20fa395d9241f38912226
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
index a78eacd8ae35..71eb5df05e8b 100644
--- a/pkgs/by-name/st/steel/package.nix
+++ b/pkgs/by-name/st/steel/package.nix
@@ -20,13 +20,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "steel";
-  version = "0.6.0-unstable-2025-02-27";
+  version = "0.6.0-unstable-2025-03-17";
 
   src = fetchFromGitHub {
     owner = "mattwparas";
     repo = "steel";
-    rev = "f1a605a0f3fe321f4605a80c4497eda2eac5ffce";
-    hash = "sha256-3Iqoy2J9wY3T5jOSjtEk1aT+Q3ncNmmpQ/LY/iyvKuY=";
+    rev = "8482d947369230b3af45e8775b78dad2379f7a1a";
+    hash = "sha256-/2j8olMZngr5tKmM0JfxM8oi+CYn05LY5406syq7jak=";
   };
 
   useFetchCargoVendor = true;
