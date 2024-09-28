From: "charB66" <nix.disparate221@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] exegol: add charB66 as maintainer
Date: Sat, 28 Sep 2024 13:39:33 +0000
Message-ID: <345103.patch.0a1effab9e6c@nixpkgs.nixlore.dev>
In-Reply-To: <345103@nixpkgs.nixlore.dev>
References: <345103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345103/commits/0a1effab9e6caa99b520b2f60c1a5870a09beb45
X-GitHub-Login: charB66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 5bc9c2a4abb2..f2ff02334168 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -43,6 +43,9 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
     license = licenses.gpl3Only;
     mainProgram = "exegol";
-    maintainers = with maintainers; [ _0b11stan ];
+    maintainers = with maintainers; [
+      _0b11stan
+      charB66
+    ];
   };
 }
