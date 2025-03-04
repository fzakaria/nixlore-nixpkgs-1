From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fixup! fluxviz: init at unstable-2024-11-08
Date: Tue, 04 Mar 2025 22:03:09 +0000
Message-ID: <387118.patch.85207e328758@nixpkgs.nixlore.dev>
In-Reply-To: <387118@nixpkgs.nixlore.dev>
References: <387118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387118/commits/85207e3287583369d4c8fd0c310523639b46f56b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxviz/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluxviz/package.nix b/pkgs/by-name/fl/fluxviz/package.nix
index 59e97a1975bd..ee97ef4663a5 100644
--- a/pkgs/by-name/fl/fluxviz/package.nix
+++ b/pkgs/by-name/fl/fluxviz/package.nix
@@ -27,6 +27,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   dependencies = with python3.pkgs; [
+    click
     numpy
     scikit-image
   ];
