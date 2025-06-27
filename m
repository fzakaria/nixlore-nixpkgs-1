From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] calligraphy: add awwpotato as maintainer
Date: Fri, 27 Jun 2025 00:00:22 +0000
Message-ID: <420378.patch.e9e2c9d83d8a@nixpkgs.nixlore.dev>
In-Reply-To: <420378@nixpkgs.nixlore.dev>
References: <420378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420378/commits/e9e2c9d83d8a46daede01b4d05ffca04a401aec3
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calligraphy/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calligraphy/package.nix b/pkgs/by-name/ca/calligraphy/package.nix
index 945dc7fd33ce..815923e84192 100644
--- a/pkgs/by-name/ca/calligraphy/package.nix
+++ b/pkgs/by-name/ca/calligraphy/package.nix
@@ -58,7 +58,10 @@ python3Packages.buildPythonApplication rec {
       cc0
     ];
     mainProgram = "calligraphy";
-    maintainers = with lib.maintainers; [ aleksana ];
+    maintainers = with lib.maintainers; [
+      aleksana
+      awwpotato
+    ];
     platforms = lib.platforms.linux;
   };
 }
