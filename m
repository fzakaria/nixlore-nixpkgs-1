From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: unstable-2024-03-04 -> xrGetSystem-regression-unstable-2024-03-04
Date: Mon, 08 Apr 2024 17:50:18 +0000
Message-ID: <302625.patch.876b7f05eefe@nixpkgs.nixlore.dev>
In-Reply-To: <302625@nixpkgs.nixlore.dev>
References: <302625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302625/commits/876b7f05eefe94bb6a1a9ace655d6f6a6a0378f6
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
