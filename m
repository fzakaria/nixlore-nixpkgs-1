From: "Pietro Zaccarini" <pietrozaccarini6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lite-xl: update to version 2.1.7
Date: Sat, 07 Dec 2024 20:26:44 +0000
Message-ID: <362925.patch.3eee5573adee@nixpkgs.nixlore.dev>
In-Reply-To: <362925@nixpkgs.nixlore.dev>
References: <362925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362925/commits/3eee5573adeec7a660192755ea5a880d825200c3
X-GitHub-Login: Zacca007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lite-xl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
index ac13fc3bf566..e38e63a4e625 100644
--- a/pkgs/applications/editors/lite-xl/default.nix
+++ b/pkgs/applications/editors/lite-xl/default.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lite-xl";
-  version = "2.1.5";
+  version = "2.1.7";
 
   src = fetchFromGitHub {
     owner = "lite-xl";
     repo = "lite-xl";
     rev = "v${version}";
-    hash = "sha256-awXcmYAvQUdFUr2vFlnBt8WTLrACREfB7J8HoSyVPTs=";
+    hash = "sha256-Ig0XDxnll/zruAwWHwuXiqumBXgAPxuK0E1ELupvcXo=";
   };
 
   nativeBuildInputs = [ meson ninja pkg-config ];
