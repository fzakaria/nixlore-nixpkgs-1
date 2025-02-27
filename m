From: "Sumner Evans" <sumner.evans@automattic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] matrix-synapse: 1.124.0 -> 1.125
Date: Thu, 27 Feb 2025 19:09:49 +0000
Message-ID: <385621.patch.74d7b56adbd2@nixpkgs.nixlore.dev>
In-Reply-To: <385621@nixpkgs.nixlore.dev>
References: <385621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385621/commits/74d7b56adbd2f209a77f00603da1a34557a8d03b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/element-hq/synapse/releases/tag/v1.125.0

Signed-off-by: Sumner Evans <sumner.evans@automattic.com>
(cherry picked from commit 55484022156b02fd5cf179ba1f2dc6a8ae8720fb)
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index 96b6b59cc9e9..9ffa40a38b60 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -17,20 +17,20 @@ let
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.124.0";
+  version = "1.125.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "synapse";
     rev = "v${version}";
-    hash = "sha256-hL1MdngaAVqgdN8GS9m3jn4twsbX0GPFa5cq+SCJ1oI=";
+    hash = "sha256-eo4JxNhVdAUeUmh0yUDE7+6csNbgdrYvf7UU/AMce7U=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-OIrjBhjSavJubpcMtHLrfuK7uhfNd+AHKUmHno32yo4=";
+    hash = "sha256-eAlybi5yDlnhdvVet5Xab4s1emyJrlQuEf3YzusU2M4=";
   };
 
   postPatch = ''
