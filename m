From: "lolbinarycat" <dogedoge61+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cosh: fix version string
Date: Thu, 22 Feb 2024 00:07:03 +0000
Message-ID: <290513.patch.cf5c5ed1c498@nixpkgs.nixlore.dev>
In-Reply-To: <290513@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513/commits/cf5c5ed1c49859506569e44678d072bd5c164188
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/co/cosh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index 19a581563921..ac14c45f9cd5 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cosh";
-  version = "unstable-2024-01-27";
+  version = "0.1-unstable-2024-01-27";
   src = fetchFromGitHub {
     repo = "cosh";
     owner = "tomhrr";
