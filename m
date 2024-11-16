From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] snallygaster: update license
Date: Sat, 16 Nov 2024 09:00:02 +0000
Message-ID: <356411.patch.475a161ca47d@nixpkgs.nixlore.dev>
In-Reply-To: <356411@nixpkgs.nixlore.dev>
References: <356411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356411/commits/475a161ca47d96e78236ea054e653997ce81409e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer CCO

https://github.com/hannob/snallygaster/blob/main/LICENSE
---
 pkgs/by-name/sn/snallygaster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snallygaster/package.nix b/pkgs/by-name/sn/snallygaster/package.nix
index d018eb745ed2..c99b11bab86d 100644
--- a/pkgs/by-name/sn/snallygaster/package.nix
+++ b/pkgs/by-name/sn/snallygaster/package.nix
@@ -34,7 +34,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Tool to scan for secret files on HTTP servers";
     homepage = "https://github.com/hannob/snallygaster";
-    license = licenses.cc0;
+    license = licenses.bsd0;
     maintainers = with maintainers; [ fab ];
     mainProgram = "snallygaster";
   };
