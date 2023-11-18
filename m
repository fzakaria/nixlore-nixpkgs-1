From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zix: enable tests
Date: Sat, 18 Nov 2023 18:36:52 +0000
Message-ID: <268343.patch.fc89fbc200a5@nixpkgs.nixlore.dev>
In-Reply-To: <268343@nixpkgs.nixlore.dev>
References: <268343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268343/commits/fc89fbc200a5efd008e8823a78b4d7f2070d0cc2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/zix/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/audio/zix/default.nix b/pkgs/development/libraries/audio/zix/default.nix
index 60df0295c8c0..0fc0635747e5 100644
--- a/pkgs/development/libraries/audio/zix/default.nix
+++ b/pkgs/development/libraries/audio/zix/default.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
     "-Ddocs=disabled"
   ];
 
+  doCheck = true;
+
   meta = with lib; {
     description = "A lightweight C99 portability and data structure library";
     homepage = "https://gitlab.com/drobilla/zix";
