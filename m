From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libpg_query: 15-4.2.4 -> 16-5.0.0
Date: Thu, 21 Dec 2023 07:09:31 +0000
Message-ID: <275776.patch.d99923dca9e9@nixpkgs.nixlore.dev>
In-Reply-To: <275776@nixpkgs.nixlore.dev>
References: <275776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275776/commits/d99923dca9e98de7417105046401f65b424dea50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pganalyze/libpg_query/compare/15-4.2.4...16-5.0.0

Changelog: https://github.com/pganalyze/libpg_query/blob/16-5.0.0/CHANGELOG.md
---
 pkgs/development/libraries/libpg_query/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libpg_query/default.nix b/pkgs/development/libraries/libpg_query/default.nix
index 05abef18eb44..e74c0b781055 100644
--- a/pkgs/development/libraries/libpg_query/default.nix
+++ b/pkgs/development/libraries/libpg_query/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libpg_query";
-  version = "15-4.2.4";
+  version = "16-5.0.0";
 
   src = fetchFromGitHub {
     owner = "pganalyze";
     repo = "libpg_query";
     rev = version;
-    hash = "sha256-m9d5vDXIm6ORdrAeF+NtL9ayBuzNLV0i0/WD8xdjwbA=";
+    hash = "sha256-nO4ZqjEpQqmIZcsrhayGhjD4HKUBD1tEZg/khmdgK68=";
   };
 
   nativeBuildInputs = [ which ];
