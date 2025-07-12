From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxGTK32: 3.2.7.1 -> 3.2.8.1
Date: Sat, 12 Jul 2025 02:54:32 +0000
Message-ID: <424495.patch.782e7931963a@nixpkgs.nixlore.dev>
In-Reply-To: <424495@nixpkgs.nixlore.dev>
References: <424495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424495/commits/782e7931963a42fbcca2b9e7f0b73e9bdfdf41c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wxWidgets/wxWidgets/releases/tag/v3.2.8
https://github.com/wxWidgets/wxWidgets/releases/tag/v3.2.8.1
(cherry picked from commit 16261208fcf5ab6e5fadde0d43c149c982a24dba)
---
 pkgs/by-name/wx/wxGTK32/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index 32d7c9489df9..f3cc7693a4b8 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -47,13 +47,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "wxwidgets";
-  version = "3.2.7.1";
+  version = "3.2.8.1";
 
   src = fetchFromGitHub {
     owner = "wxWidgets";
     repo = "wxWidgets";
     rev = "v${version}";
-    hash = "sha256-CKU0Aa78YrtGKLE9/MF9VNc2fmzPZ1j4lviX1aAv9cQ=";
+    hash = "sha256-aXI59oN5qqds6u2/6MI7BYLbFPy3Yrfn2FGTfxlPG7o=";
   };
 
   nativeBuildInputs = [ pkg-config ];
