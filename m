From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cpuset: remove thiagokokada from maintainers
Date: Mon, 08 Jan 2024 11:56:49 +0000
Message-ID: <279590.patch.1febd49b97bf@nixpkgs.nixlore.dev>
In-Reply-To: <279590@nixpkgs.nixlore.dev>
References: <279590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279590/commits/1febd49b97bfc307ce8fb0fd61d69bb36b90b340
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpuset/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cp/cpuset/package.nix b/pkgs/by-name/cp/cpuset/package.nix
index cabb48c23d98..f6fcf609c0c1 100644
--- a/pkgs/by-name/cp/cpuset/package.nix
+++ b/pkgs/by-name/cp/cpuset/package.nix
@@ -29,7 +29,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/SUSE/cpuset";
     license = licenses.gpl2;
     mainProgram = "cset";
-    maintainers = with maintainers; [ thiagokokada wykurz ];
+    maintainers = with maintainers; [ wykurz ];
     platforms = platforms.linux;
   };
 }
