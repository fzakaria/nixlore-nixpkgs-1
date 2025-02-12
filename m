From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] Update pkgs/development/python-modules/posting/default.nix
Date: Wed, 12 Feb 2025 13:47:40 +0000
Message-ID: <381460.patch.c1b63433d7f7@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/c1b63433d7f77abfd79e732814f2a51e4eb07dfc
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/development/python-modules/posting/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index aaa094c9a8af..961ca495823c 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -46,7 +46,7 @@ in python3Packages.buildPythonPackage rec {
   pname = "posting";
   version = "2.3.0";
 
-  src = python3Packages.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "darrenburns";
     repo = "posting";
     rev = version;
