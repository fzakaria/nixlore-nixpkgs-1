From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpd: 1.35 -> 1.3.7-windows-alpha
Date: Fri, 25 Oct 2024 10:26:47 +0000
Message-ID: <351139.patch.5a62474644dd@nixpkgs.nixlore.dev>
In-Reply-To: <351139@nixpkgs.nixlore.dev>
References: <351139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351139/commits/5a62474644dd8072d4303e7262f6d63596b53c6d
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/warpd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
index a2957a4edb6e..9bd48a418806 100644
--- a/pkgs/applications/misc/warpd/default.nix
+++ b/pkgs/applications/misc/warpd/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "warpd";
-  version = "1.3.5";
+  version = "1.3.7-windows-alpha";
 
   src = fetchFromGitHub {
     owner = "rvaiya";
     repo = "warpd";
     rev = "v${version}";
-    hash = "sha256-5B3Ec+R1vF2iI0ennYcsRlnFXJkSns0jVbyAWJA4lTU=";
+    hash = "sha256-O0LNMzQnl1La5fQxvoApk6BCVZBp7Zvo96Oxyy9ZZ48=";
     leaveDotGit = true;
   };
 
