From: "DamitusThyYeetus123" <108782125+DamitusThyYeetus123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openttd: 14.0 -> 14.1
Date: Sun, 14 Apr 2024 06:04:29 +0000
Message-ID: <303969.patch.09864485c507@nixpkgs.nixlore.dev>
In-Reply-To: <303969@nixpkgs.nixlore.dev>
References: <303969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303969/commits/09864485c5076426c9235b679396d7c39bc8d981
X-GitHub-Login: DamitusThyYeetus123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index 5fd6f26b6655..268cead62dc4 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -32,11 +32,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "openttd";
-  version = "14.0";
+  version = "14.1";
 
   src = fetchzip {
     url = "https://cdn.openttd.org/openttd-releases/${version}/${pname}-${version}-source.tar.xz";
-    hash = "sha256-7wOyP2h5qHNFjdmHf/62W+cAb6C+UEBPswPx48p3AjU=";
+    hash = "sha256-YT4IE/rJ9pnpeMWKbOra6AbSUwW19RwOKlXkxwoMeKY=";
   };
 
   nativeBuildInputs = [ cmake pkg-config makeWrapper ];
