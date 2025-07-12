From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzy: 1.0 -> 1.1
Date: Sat, 12 Jul 2025 07:16:23 +0000
Message-ID: <424523.patch.12da12f8abb2@nixpkgs.nixlore.dev>
In-Reply-To: <424523@nixpkgs.nixlore.dev>
References: <424523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424523/commits/12da12f8abb21874e8b3aacaaafbd982872172cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fz/fzy/package.nix b/pkgs/by-name/fz/fzy/package.nix
index 98842aa0cb97..78cdea800f9f 100644
--- a/pkgs/by-name/fz/fzy/package.nix
+++ b/pkgs/by-name/fz/fzy/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fzy";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "jhawthorn";
     repo = "fzy";
     rev = version;
-    sha256 = "1gkzdvj73f71388jvym47075l9zw61v6l8wdv2lnc0mns6dxig0k";
+    sha256 = "sha256-ZGAt8rW21WFGuf/nE44ZrL68L/RmTYCBzuXWhidqJB8=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
