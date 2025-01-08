From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_tartan:_0.3.0-unstable-2023-10-11_=E2=86=92_0.3.0-u?= =?utf-8?q?nstable-2025-01-07?=
Date: Wed, 08 Jan 2025 08:41:22 +0000
Message-ID: <372068.patch.97720ca0c65f@nixpkgs.nixlore.dev>
In-Reply-To: <372068@nixpkgs.nixlore.dev>
References: <372068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372068/commits/97720ca0c65fc45ca3e31f50a66ac8fb7aa7f5c1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/tartan/tartan/-/compare/4a7c945535d746d3d874ebebc0217715d674a862...983aaf238946ced55da8824c1170a254992d9717
---
 pkgs/by-name/ta/tartan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tartan/package.nix b/pkgs/by-name/ta/tartan/package.nix
index 56c18653dfb2..d4e2a4f03286 100644
--- a/pkgs/by-name/ta/tartan/package.nix
+++ b/pkgs/by-name/ta/tartan/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation {
   pname = "tartan";
-  version = "0.3.0-unstable-2023-10-11";
+  version = "0.3.0-unstable-2025-01-07";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "tartan";
     repo = "tartan";
-    rev = "4a7c945535d746d3d874ebebc0217715d674a862";
-    hash = "sha256-DYvbBGgytf1JOYKejZB+ReehD8iKm1n4BhMmLQURay0=";
+    rev = "983aaf238946ced55da8824c1170a254992d9717";
+    hash = "sha256-4w9cAs6kA+RAmi2CC+5CHB1UWC+7zkBqvZlHAdgENu4=";
   };
 
   nativeBuildInputs = [
