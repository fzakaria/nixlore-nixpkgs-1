From: "Jess Kay" <jesskay@psquid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.brother-ql: Correct license from gpl3 to gpl3only
Date: Thu, 18 Jul 2024 22:16:15 +0000
Message-ID: <328273.patch.fb8f922cc534@nixpkgs.nixlore.dev>
In-Reply-To: <328273@nixpkgs.nixlore.dev>
References: <328273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328273/commits/fb8f922cc534153513ae96337e661649c1038d09
X-GitHub-Login: jesskay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/development/python-modules/brother-ql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
index 77988d86fa44..b1d27d882cdd 100644
--- a/pkgs/development/python-modules/brother-ql/default.nix
+++ b/pkgs/development/python-modules/brother-ql/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
       (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800, QL-820NWB, QL-1050 and more)
     '';
     homepage = "https://github.com/LunarEclipse363/brother_ql_next";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ grahamc ];
     mainProgram = "brother_ql";
   };
