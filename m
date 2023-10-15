From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] unrar-cffi: init at 0.2.2
Date: Sun, 15 Oct 2023 13:38:38 +0000
Message-ID: <261218.patch.9174b6f4f7a8@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/9174b6f4f7a811ec822a25a9752d0cd20ea3daa3
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python unrar cffi edition
---
 pkgs/development/python-modules/unrar-cffi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/unrar-cffi/default.nix b/pkgs/development/python-modules/unrar-cffi/default.nix
index e49d6837024f..a3f1b86b5e22 100644
--- a/pkgs/development/python-modules/unrar-cffi/default.nix
+++ b/pkgs/development/python-modules/unrar-cffi/default.nix
@@ -25,6 +25,6 @@ buildPythonPackage rec {
     description = "Read RAR file from python -- cffi edition";
     homepage = "https://github.com/davide-romanini/unrar-cffi";
     license = licenses.asl20;
-    maintainers = with maintainers; [  ];
+    maintainers = with maintainers; [ provenzano ];
   };
 }
