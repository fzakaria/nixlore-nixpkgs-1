From: "Manfred Gawlas" <103445310+pingponghero12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Updated version
Date: Fri, 14 Feb 2025 14:09:33 +0000
Message-ID: <382059.patch.b997fc0284a3@nixpkgs.nixlore.dev>
In-Reply-To: <382059@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059/commits/b997fc0284a34f6d483a93c6a708ac6c0b853428
X-GitHub-Login: pingponghero12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/pd/pdftms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
index f05a203ad4a0..b5bc82165f6e 100644
--- a/pkgs/by-name/pd/pdftms/package.nix
+++ b/pkgs/by-name/pd/pdftms/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "pdftms";
-  version = "1.0.0";
+  version = "0-unstable-2025-02-14";
 
   src = fetchFromGitHub {
     owner = "pingponghero12";
