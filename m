From: "Melody Kelly" <melody@melody.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ART: 1.24.2 -> 1.25.3.1
Date: Sun, 09 Mar 2025 04:54:36 +0000
Message-ID: <388366.patch.cbd539c1bd3a@nixpkgs.nixlore.dev>
In-Reply-To: <388366@nixpkgs.nixlore.dev>
References: <388366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388366/commits/cbd539c1bd3a52b8c4457b2cfdccbd8817892dba
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/artpixls/ART/compare/1.24.2...1.25.3.1
---
 pkgs/by-name/ar/art/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 4e9c25474758..86d6037fe829 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -40,7 +40,7 @@
 
 stdenv.mkDerivation rec {
   pname = "ART";
-  version = "1.24.2";
+  version = "1.25.3.1";
 
   src = fetchFromGitHub {
     owner = "artpixls";
