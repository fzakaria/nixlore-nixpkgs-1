From: "charB66" <nix.disparate221@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] exegol: add charB66 as maintainer
Date: Wed, 27 Nov 2024 20:37:22 +0000
Message-ID: <359667.patch.d40bf1f00bef@nixpkgs.nixlore.dev>
In-Reply-To: <359667@nixpkgs.nixlore.dev>
References: <359667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359667/commits/d40bf1f00bef8c07db4768ed576d14ca8dd075c2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a1effab9e6caa99b520b2f60c1a5870a09beb45)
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
