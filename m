From: "sjau" <github.com_2022.02.04_1643985031@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/by-name/ea/easysnap/package.nix
Date: Tue, 20 May 2025 18:50:59 +0000
Message-ID: <409152.patch.8c03b5b3fd79@nixpkgs.nixlore.dev>
In-Reply-To: <409152@nixpkgs.nixlore.dev>
References: <409152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409152/commits/8c03b5b3fd795d35677bbccd79a381fcb966e609
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
 pkgs/by-name/ea/easysnap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easysnap/package.nix b/pkgs/by-name/ea/easysnap/package.nix
index b38435b441f4..62a28067a07a 100644
--- a/pkgs/by-name/ea/easysnap/package.nix
+++ b/pkgs/by-name/ea/easysnap/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "easysnap";
-  version = "unstable-2025-05-20";
+  version = "0-unstable-2025-05-20";
 
   src = fetchFromGitHub {
     owner = "sjau";
