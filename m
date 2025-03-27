From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f3: 8.0 -> 9.0
Date: Thu, 27 Mar 2025 14:18:15 +0000
Message-ID: <393750.patch.dfce58ee79f6@nixpkgs.nixlore.dev>
In-Reply-To: <393750@nixpkgs.nixlore.dev>
References: <393750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393750/commits/dfce58ee79f6e020fb9be41a718def3804f1af14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/f3/f3/package.nix b/pkgs/by-name/f3/f3/package.nix
index fec3b3ab6319..5526cedf27e6 100644
--- a/pkgs/by-name/f3/f3/package.nix
+++ b/pkgs/by-name/f3/f3/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "f3";
-  version = "8.0";
+  version = "9.0";
 
   src = fetchFromGitHub {
     owner = "AltraMayor";
     repo = "f3";
     rev = "v${version}";
-    sha256 = "17l5vspfcgfbkqg7bakp3gql29yb05gzawm8n3im30ilzdr53678";
+    sha256 = "sha256-ZajlFGXJcYUVe/wUFfdPYVW8stOo1Aqe8uD2Bm9KIk0=";
   };
 
   postPatch = ''
