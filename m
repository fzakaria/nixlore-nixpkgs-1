From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] smassh: add maintainer kraanzu
Date: Tue, 01 Oct 2024 02:31:47 +0000
Message-ID: <345631.patch.0820598d99c5@nixpkgs.nixlore.dev>
In-Reply-To: <345631@nixpkgs.nixlore.dev>
References: <345631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345631/commits/0820598d99c5cb45cca39e19fe1581c074f9b491
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smassh/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smassh/package.nix b/pkgs/by-name/sm/smassh/package.nix
index cb8cd86814d8..6b8e56a3b804 100644
--- a/pkgs/by-name/sm/smassh/package.nix
+++ b/pkgs/by-name/sm/smassh/package.nix
@@ -48,7 +48,10 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/kraanzu/smassh";
     changelog = "https://github.com/kraanzu/smassh/blob/main/CHANGELOG.md";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ aimpizza ];
+    maintainers = with maintainers; [
+      aimpizza
+      kraanzu
+    ];
     mainProgram = "smassh";
   };
 }
