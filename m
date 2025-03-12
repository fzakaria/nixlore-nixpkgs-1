From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogui: 1.5.4a -> 1.6.0
Date: Wed, 12 Mar 2025 19:29:26 +0000
Message-ID: <389326.patch.e42a3f8bcc31@nixpkgs.nixlore.dev>
In-Reply-To: <389326@nixpkgs.nixlore.dev>
References: <389326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389326/commits/e42a3f8bcc3152d70ef6cf56c516e667da77aed8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gogui/package.nix b/pkgs/by-name/go/gogui/package.nix
index ebcaac4910c3..224ac8d00199 100644
--- a/pkgs/by-name/go/gogui/package.nix
+++ b/pkgs/by-name/go/gogui/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gogui";
-  version = "1.5.4a";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "Remi-Coulom";
     repo = "gogui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UFhOk2mAnTtxfwEOHquN64YDCRq7nNUqZAPQf77MEEw=";
+    hash = "sha256-pJGZpSFdOvMkeetdX3+wB+8sk3LO6znJ0dUNvjOmiB8=";
   };
 
   nativeBuildInputs = [
