From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libchewing: canonicalise unstable version naming
Date: Sat, 25 May 2024 09:07:05 +0000
Message-ID: <314538.patch.222c7ca7a9d0@nixpkgs.nixlore.dev>
In-Reply-To: <314538@nixpkgs.nixlore.dev>
References: <314538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314538/commits/222c7ca7a9d0102232f0ed8b9be7ace0f04175a5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefix the "unstable" (untagged) version with the previously tagged
version number.
---
 pkgs/by-name/li/libchewing/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
index 7cfa864fc06f..e40cd9ddd52e 100644
--- a/pkgs/by-name/li/libchewing/package.nix
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libchewing";
-  version = "unstable-2020-06-27";
+  version = "0.5.1-unstable-2020-06-27";
 
   src = fetchFromGitHub {
     owner = "chewing";
