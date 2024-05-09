From: "admercs" <adam.michael.erickson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/79] update
Date: Thu, 09 May 2024 22:31:29 +0000
Message-ID: <310445.patch.86e9129c55ca@nixpkgs.nixlore.dev>
In-Reply-To: <310445@nixpkgs.nixlore.dev>
References: <310445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310445/commits/86e9129c55ca187b2e05da361c351edc824f0352
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.gitignore b/.gitignore
index 0d842fe9aad3..ddf74a728214 100644
--- a/.gitignore
+++ b/.gitignore
@@ -38,3 +38,6 @@ update-git-commits.txt
 /pkgs/games/
 /pkgs/desktops/
 !/pkgs/desktops/gnome/
+
+# mkdocs gh-deploy
+build_docs/
