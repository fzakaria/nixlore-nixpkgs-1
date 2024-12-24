From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2024-11-02 -> 0-unstable-2024-12-21
Date: Tue, 24 Dec 2024 15:18:48 +0000
Message-ID: <367938.patch.e31f26ecf883@nixpkgs.nixlore.dev>
In-Reply-To: <367938@nixpkgs.nixlore.dev>
References: <367938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367938/commits/e31f26ecf883f328678840e553b0a34f911051c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index bca9fc2f36e5..b503fecfb138 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2024-11-02";
+  version = "0-unstable-2024-12-21";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "b210d0cfbd2a3cc6edd4709dd0a92c479bfca10b";
-    hash = "sha256-ETjLN40G4I0FEsQgNY8JM4AInqyb3yJwEJTGqdIHGWg=";
+    rev = "e3912a4b3ac2c202d89face3fef3d41eb1d7fcd6";
+    hash = "sha256-zx0F41szn5qlc2MNjt1vizLIsIFQ67fp5cb8U8UUgtY=";
   };
 
   propagatedBuildInputs = [ lua ];
