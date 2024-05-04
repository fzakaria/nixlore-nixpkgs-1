From: "John Lago" <750845+Lagoja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove trailing comma
Date: Sat, 04 May 2024 00:15:31 +0000
Message-ID: <308923.patch.51231f7fb248@nixpkgs.nixlore.dev>
In-Reply-To: <308923@nixpkgs.nixlore.dev>
References: <308923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308923/commits/51231f7fb2482ed6d9a28f247e7b8cd77d857d29
X-GitHub-Login: Lagoja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/dumb-init/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/dumb-init/default.nix b/pkgs/applications/virtualization/dumb-init/default.nix
index a7cba0045491..460fea10e148 100644
--- a/pkgs/applications/virtualization/dumb-init/default.nix
+++ b/pkgs/applications/virtualization/dumb-init/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, glibc, }:
+{ lib, stdenv, fetchFromGitHub, glibc }:
 
 stdenv.mkDerivation rec {
   pname = "dumb-init";
