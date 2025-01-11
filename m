From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dstp: 0.4.0 -> 0.4.23
Date: Sat, 11 Jan 2025 04:54:34 +0000
Message-ID: <372837.patch.7fd551d76c79@nixpkgs.nixlore.dev>
In-Reply-To: <372837@nixpkgs.nixlore.dev>
References: <372837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372837/commits/7fd551d76c797800f0a6ac7afc928d4e79bd9cc6
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dstp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ds/dstp/package.nix b/pkgs/by-name/ds/dstp/package.nix
index 66fd89f7d8f3..c06a34434a56 100644
--- a/pkgs/by-name/ds/dstp/package.nix
+++ b/pkgs/by-name/ds/dstp/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "dstp";
-  version = "0.4.0";
+  version = "0.4.23";
 
   src = fetchFromGitHub {
     owner = "ycd";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-YvuUgHHa8Egk+bbSI0SH0i3YrKWRbzjAckNG32RBRXw=";
+    sha256 = "sha256-QODp9IbIc2Z7N/xfRd0UV9r8t6RndOjdGe9hQXJyiN0=";
   };
 
-  vendorHash = "sha256-qNH71MPKOC0ld7xxppjZrHSTJ6t8E0LljM1OzT7pM9g=";
+  vendorHash = "sha256-EE3xSRu7zAuQjaXCdTD924K6OamEkdxHYEaM0rW/O+o=";
 
   # Tests require network connection, but is not allowed by nix
   doCheck = false;
