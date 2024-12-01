From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transgui: 5.18.0-unstable-2024-02-26 -> 5.18.0-unstable-2024-10-03
Date: Sun, 01 Dec 2024 10:04:17 +0000
Message-ID: <360721.patch.3375bda5ead5@nixpkgs.nixlore.dev>
In-Reply-To: <360721@nixpkgs.nixlore.dev>
References: <360721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360721/commits/3375bda5ead5ec61fb21a982fcd1f7188263d868
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transgui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/transgui/package.nix b/pkgs/by-name/tr/transgui/package.nix
index 6985ee6770b1..6444bc72df40 100644
--- a/pkgs/by-name/tr/transgui/package.nix
+++ b/pkgs/by-name/tr/transgui/package.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "transgui";
-  version = "5.18.0-unstable-2024-02-26";
+  version = "5.18.0-unstable-2024-10-03";
 
   src = fetchFromGitHub {
     owner = "transmission-remote-gui";
     repo = "transgui";
-    rev = "25df397d92fbd53b970ef72a6ffd9f644458f935";
-    hash = "sha256-jQIe2vTDeJM/lhl6alNhEPOqXjyd18x+Kg29+le/dks=";
+    rev = "8854357ece266e749e8981a93c8002465a93d8f2";
+    hash = "sha256-8ycivjjPeXBdPbqNNlO2hcre6T9sFhqg6vUfCREtd8k=";
   };
 
   nativeBuildInputs = [ pkg-config unzip ];
