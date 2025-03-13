From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] updated gitignore
Date: Thu, 13 Mar 2025 18:17:37 +0000
Message-ID: <389581.patch.f5253acf0b01@nixpkgs.nixlore.dev>
In-Reply-To: <389581@nixpkgs.nixlore.dev>
References: <389581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389581/commits/f5253acf0b0189a0e6c5cdffd8f3e0daf76de35a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.gitignore b/.gitignore
index 4327aeb119e5..a30b059b4d65 100644
--- a/.gitignore
+++ b/.gitignore
@@ -22,7 +22,7 @@ tags
 .version-suffix
 .direnv
 .envrc
-
+/pkgs/development/python-modules/nglview/flake.*
 .DS_Store
 .mypy_cache
 __pycache__
