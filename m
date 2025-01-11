From: "scyilk" <61586104+scyilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiramisu: 2.0-unstable-2023-03-29 -> 2.0.20240610 Updates version number to the upstream one, release content doesn't change
Date: Sat, 11 Jan 2025 12:22:59 +0000
Message-ID: <372917.patch.6b30c2f7ead5@nixpkgs.nixlore.dev>
In-Reply-To: <372917@nixpkgs.nixlore.dev>
References: <372917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372917/commits/6b30c2f7ead55f2b9b64cd5c5b25b1ea9fa8d296
X-GitHub-Login: scyilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiramisu/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tiramisu/package.nix b/pkgs/by-name/ti/tiramisu/package.nix
index c4a3c2cad4e5..6c87b8440c4d 100644
--- a/pkgs/by-name/ti/tiramisu/package.nix
+++ b/pkgs/by-name/ti/tiramisu/package.nix
@@ -10,12 +10,11 @@
 stdenv.mkDerivation rec {
   pname = "tiramisu";
   # FIXME: once a newer release in upstream is available
-  version = "2.0-unstable-2023-03-29";
+  version = "2.0.20240610";
 
   src = fetchFromGitHub {
     owner = "Sweets";
     repo = "tiramisu";
-    # FIXME: use the current HEAD commit as upstream has no releases since 2021
     rev = "5dddd83abd695bfa15640047a97a08ff0a8d9f9b";
     hash = "sha256-owYk/YFwJbqO6/dbGKPE8SnmmH4KvH+o6uWptqQtpfI=";
   };
