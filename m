From: "Maciej J" <mjarosie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] set name explicitly
Date: Fri, 08 Mar 2024 22:40:50 +0000
Message-ID: <294367.patch.2f105f4df1db@nixpkgs.nixlore.dev>
In-Reply-To: <294367@nixpkgs.nixlore.dev>
References: <294367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294367/commits/2f105f4df1dbec23135798ecb4705dddfb96eb42
X-GitHub-Login: mjarosie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 pkgs/by-name/op/openfga/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
index 5fcccee71599..320bb3e4a270 100644
--- a/pkgs/by-name/op/openfga/package.nix
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -6,7 +6,7 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "openfga";
-    repo = pname;
+    repo = "openfga";
     rev = "v${version}";
     sha256 = "sha256-lqAoIOnizfvZm/NjGeinXzoci+ykmzdFtLDGeNoi97c=";
   };
