From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphw00f: 1.1.19 -> 1.2.1
Date: Sat, 19 Apr 2025 04:06:30 +0000
Message-ID: <399948.patch.296eb79f262c@nixpkgs.nixlore.dev>
In-Reply-To: <399948@nixpkgs.nixlore.dev>
References: <399948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399948/commits/296eb79f262cd59f9c3c0e33dcb6720ba4515213
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphw00f/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphw00f/package.nix b/pkgs/by-name/gr/graphw00f/package.nix
index f77d33c1540e..35560b8b7149 100644
--- a/pkgs/by-name/gr/graphw00f/package.nix
+++ b/pkgs/by-name/gr/graphw00f/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "graphw00f";
-  version = "1.1.19";
+  version = "1.2.1";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "dolevf";
     repo = "graphw00f";
     tag = version;
-    hash = "sha256-w2iVgs3WnEYCiCfwxB/HcwNRoWTlLfVJIzfp1VbrQXA=";
+    hash = "sha256-8fOvcc//UdDawgGMAhbYQ/O5kd1l2skWGDlFNYocNY8=";
   };
 
   dependencies = with python3.pkgs; [ requests ];
