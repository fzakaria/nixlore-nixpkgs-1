From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: unstable-2024-03-04 -> xrGetSystem-regression-unstable-2024-03-04
Date: Wed, 20 Mar 2024 22:18:58 +0000
Message-ID: <297552.patch.4c5d02b467bc@nixpkgs.nixlore.dev>
In-Reply-To: <297552@nixpkgs.nixlore.dev>
References: <297552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297552/commits/4c5d02b467bc371c5a5a33ff160fb9ebcf2386f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencomposite/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index dff4e5988cda..70c11e48f0e4 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation {
   pname = "opencomposite";
-  version = "unstable-2024-03-04";
+  version = "xrGetSystem-regression-unstable-2024-03-04";
 
   src = fetchFromGitLab {
     owner = "znixian";
