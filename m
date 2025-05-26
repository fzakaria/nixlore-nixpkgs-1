From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smenu: 1.4.0 -> 1.5.0
Date: Mon, 26 May 2025 18:57:59 +0000
Message-ID: <411204.patch.db74113a3ef6@nixpkgs.nixlore.dev>
In-Reply-To: <411204@nixpkgs.nixlore.dev>
References: <411204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411204/commits/db74113a3ef6c78486ac7abe11f2d3101c2e0176
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smenu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smenu/package.nix b/pkgs/by-name/sm/smenu/package.nix
index 8a76da58bd4b..050bf021d522 100644
--- a/pkgs/by-name/sm/smenu/package.nix
+++ b/pkgs/by-name/sm/smenu/package.nix
@@ -6,14 +6,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.4.0";
+  version = "1.5.0";
   pname = "smenu";
 
   src = fetchFromGitHub {
     owner = "p-gen";
     repo = "smenu";
     rev = "v${version}";
-    sha256 = "sha256-pAbtTqDIdDWReeaRK7UHXh/PS5f44/PRWaICluH02ec=";
+    sha256 = "sha256-nTQe6sCMHGRW7Djpv33xY8nL4a7ZyC9YM7PGOvmpuSM=";
   };
 
   buildInputs = [ ncurses ];
