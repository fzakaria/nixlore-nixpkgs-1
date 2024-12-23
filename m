From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pfetch: add phanirithvij as maintainer
Date: Mon, 23 Dec 2024 07:26:20 +0000
Message-ID: <367570.patch.c4db87b6bc10@nixpkgs.nixlore.dev>
In-Reply-To: <367570@nixpkgs.nixlore.dev>
References: <367570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367570/commits/c4db87b6bc10929ccd0ca2eacd834cfc0d5643d3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/pf/pfetch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pf/pfetch/package.nix b/pkgs/by-name/pf/pfetch/package.nix
index 1b8bf64834a2..a545a2f426bd 100644
--- a/pkgs/by-name/pf/pfetch/package.nix
+++ b/pkgs/by-name/pf/pfetch/package.nix
@@ -27,7 +27,10 @@ stdenvNoCC.mkDerivation rec {
     changelog = "https://github.com/Un1q32/pfetch/releases/tag/${version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ equirosa ];
+    maintainers = with lib.maintainers; [
+      equirosa
+      phanirithvij
+    ];
     mainProgram = "pfetch";
   };
 }
