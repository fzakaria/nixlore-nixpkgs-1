From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subread: 2.0.7 -> 2.0.8
Date: Thu, 05 Dec 2024 06:52:25 +0000
Message-ID: <361977.patch.4d9e16e24ac9@nixpkgs.nixlore.dev>
In-Reply-To: <361977@nixpkgs.nixlore.dev>
References: <361977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361977/commits/4d9e16e24ac90b232d823c205612b7d2c8726003
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subread/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/subread/package.nix b/pkgs/by-name/su/subread/package.nix
index 66fc2152a4e7..287e55cb0a74 100644
--- a/pkgs/by-name/su/subread/package.nix
+++ b/pkgs/by-name/su/subread/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "subread";
-  version = "2.0.7";
+  version = "2.0.8";
 
   src = fetchurl {
     url = "mirror://sourceforge/subread/subread-${version}/subread-${version}-source.tar.gz";
-    sha256 = "sha256-/tjt3hn52NiqEo721K5atnvOLb8iWJ9AlJlaE6cVq3U=";
+    sha256 = "sha256-y12t9xyFDxKKg0ciP+DOGeHBfjlZ6fPrqQ6AkGcfhXA=";
   };
 
   buildInputs = [
