From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktlint: 1.4.0 -> 1.5.0
Date: Fri, 06 Dec 2024 15:55:17 +0000
Message-ID: <362469.patch.6a2505c7f83a@nixpkgs.nixlore.dev>
In-Reply-To: <362469@nixpkgs.nixlore.dev>
References: <362469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362469/commits/6a2505c7f83a22a8e1e6c61541175d28d0c06985
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kt/ktlint/package.nix b/pkgs/by-name/kt/ktlint/package.nix
index 78784ec2bded..63f15fdd1dd4 100644
--- a/pkgs/by-name/kt/ktlint/package.nix
+++ b/pkgs/by-name/kt/ktlint/package.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ktlint";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchurl {
     url = "https://github.com/pinterest/ktlint/releases/download/${version}/ktlint";
-    sha256 = "sha256-7HAiTr1hH7klYafbucYtnrDq+2lCenZA1o4XawqEqXw=";
+    sha256 = "sha256-oWvgHcxICqsvVfREtiAUIVL2bjFWSzuTdlBtYkwooq0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
