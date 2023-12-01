From: "John Anderson" <sontek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snowmachine: Add sontek as maintainer
Date: Fri, 01 Dec 2023 02:44:25 +0000
Message-ID: <271347.patch.faf5bc67d7a0@nixpkgs.nixlore.dev>
In-Reply-To: <271347@nixpkgs.nixlore.dev>
References: <271347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271347/commits/faf5bc67d7a0dcef099c59024c90c182855e90a6
X-GitHub-Login: sontek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowmachine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snowmachine/package.nix b/pkgs/by-name/sn/snowmachine/package.nix
index c7da1dc6b00f..a6d3aedf0b41 100644
--- a/pkgs/by-name/sn/snowmachine/package.nix
+++ b/pkgs/by-name/sn/snowmachine/package.nix
@@ -20,6 +20,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/sontek/snowmachine";
     mainProgram = "snowmachine";
     license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [ djanatyn ];
+    maintainers = with maintainers; [ djanatyn sontek ];
   };
 }
