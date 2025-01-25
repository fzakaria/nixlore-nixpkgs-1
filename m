From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kpcli: 4.1.2 -> 4.1.3
Date: Sat, 25 Jan 2025 13:30:21 +0000
Message-ID: <376702.patch.dc12443c1e53@nixpkgs.nixlore.dev>
In-Reply-To: <376702@nixpkgs.nixlore.dev>
References: <376702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376702/commits/dc12443c1e53ce625bd5cd59547ed7c5e603a043
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kp/kpcli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kp/kpcli/package.nix b/pkgs/by-name/kp/kpcli/package.nix
index 52f9b4f8ed3a..4b7f09496c5d 100644
--- a/pkgs/by-name/kp/kpcli/package.nix
+++ b/pkgs/by-name/kp/kpcli/package.nix
@@ -8,12 +8,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "4.1.2";
+  version = "4.1.3";
   pname = "kpcli";
 
   src = fetchurl {
     url = "mirror://sourceforge/kpcli/${pname}-${version}.pl";
-    hash = "sha256-hvyCC8eUXNm1d1g+/kEnVllRJokChgJWzuoQB5Xd8j8=";
+    hash = "sha256-yRNj5OB/NSGoZ/aNtgLJW1PcFn5DZu5/8lQlK0F2xi8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
