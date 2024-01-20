From: "Joseph LaFreniere" <joseph.lafreniere@renaissance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Link to issue about untagged release
Date: Sat, 20 Jan 2024 19:14:08 +0000
Message-ID: <282398.patch.4fe80b57e386@nixpkgs.nixlore.dev>
In-Reply-To: <282398@nixpkgs.nixlore.dev>
References: <282398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282398/commits/4fe80b57e38667c53c43c1c1fc97a8423e424e03
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/sv/svndumpsanitizer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sv/svndumpsanitizer/package.nix b/pkgs/by-name/sv/svndumpsanitizer/package.nix
index ddce4cc35022..2c29015fbe80 100644
--- a/pkgs/by-name/sv/svndumpsanitizer/package.nix
+++ b/pkgs/by-name/sv/svndumpsanitizer/package.nix
@@ -9,6 +9,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "dsuni";
     repo = "svndumpsanitizer";
+    # https://github.com/dsuni/svndumpsanitizer/issues/22
     rev = "cbf917c000ee42fbb31a8667014a4357bbfdd6a6";
     hash = "sha256-lkVX11t0AF4y1EQQFXjPTrJmsfJhgx5Y1xj1VDlsbH0=";
   };
