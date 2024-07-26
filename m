From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fava: add sigmanificient to maintainers
Date: Fri, 26 Jul 2024 00:55:00 +0000
Message-ID: <330043.patch.e96078899dbe@nixpkgs.nixlore.dev>
In-Reply-To: <330043@nixpkgs.nixlore.dev>
References: <330043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330043/commits/e96078899dbe456d663521702441fdfcf6940f3c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fava/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
index e07cde3137d6..fa17fdda10f0 100644
--- a/pkgs/by-name/fa/fava/package.nix
+++ b/pkgs/by-name/fa/fava/package.nix
@@ -49,6 +49,9 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://beancount.github.io/fava";
     changelog = "https://beancount.github.io/fava/changelog.html";
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple ];
+    maintainers = with maintainers; [
+      bhipple
+      sigmanificient
+    ];
   };
 }
