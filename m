From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cpuset: set `meta.platforms = platforms.linux`
Date: Mon, 08 Jan 2024 11:56:47 +0000
Message-ID: <279590.patch.0101e8b78aa4@nixpkgs.nixlore.dev>
In-Reply-To: <279590@nixpkgs.nixlore.dev>
References: <279590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279590/commits/0101e8b78aa4c8c413b7578fe88ed6c9560f6804
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpuset/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cp/cpuset/package.nix b/pkgs/by-name/cp/cpuset/package.nix
index ab7e5c3c38ec..bf6d1f6f73ed 100644
--- a/pkgs/by-name/cp/cpuset/package.nix
+++ b/pkgs/by-name/cp/cpuset/package.nix
@@ -39,7 +39,8 @@ python3.pkgs.buildPythonApplication rec {
     description = "Python application that forms a wrapper around the standard Linux filesystem calls to make using the cpusets facilities in the Linux kernel easier";
     homepage = "https://github.com/lpechacek/cpuset";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ thiagokokada wykurz ];
     mainProgram = "cset";
+    maintainers = with maintainers; [ thiagokokada wykurz ];
+    platforms = platforms.linux;
   };
 }
