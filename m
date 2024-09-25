From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uv: add pyrox0 as maintainer
Date: Wed, 25 Sep 2024 19:53:12 +0000
Message-ID: <344513.patch.9f4a44981007@nixpkgs.nixlore.dev>
In-Reply-To: <344513@nixpkgs.nixlore.dev>
References: <344513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344513/commits/9f4a4498100779abf1c74d96de48b61e7f5a1d19
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 14730bf7acb1..3f5ffbfd8509 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -78,7 +78,10 @@ python3Packages.buildPythonApplication rec {
       asl20
       mit
     ];
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      pyrox0
+    ];
     mainProgram = "uv";
   };
 }
