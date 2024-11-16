From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] snallygaster: adopt
Date: Sat, 16 Nov 2024 09:00:01 +0000
Message-ID: <356411.patch.f4289ca6c367@nixpkgs.nixlore.dev>
In-Reply-To: <356411@nixpkgs.nixlore.dev>
References: <356411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356411/commits/f4289ca6c36732c7491addae1a56ad9a4556350b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snallygaster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snallygaster/package.nix b/pkgs/by-name/sn/snallygaster/package.nix
index d3c6daa2f7cb..d018eb745ed2 100644
--- a/pkgs/by-name/sn/snallygaster/package.nix
+++ b/pkgs/by-name/sn/snallygaster/package.nix
@@ -35,7 +35,7 @@ python3Packages.buildPythonApplication rec {
     description = "Tool to scan for secret files on HTTP servers";
     homepage = "https://github.com/hannob/snallygaster";
     license = licenses.cc0;
-    maintainers = [ ];
+    maintainers = with maintainers; [ fab ];
     mainProgram = "snallygaster";
   };
 }
