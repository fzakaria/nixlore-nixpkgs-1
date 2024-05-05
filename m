From: "paladhammika" <paladhammika@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove bogus maintainer
Date: Sun, 05 May 2024 06:10:41 +0000
Message-ID: <309198.patch.0b01dbcf2564@nixpkgs.nixlore.dev>
In-Reply-To: <309198@nixpkgs.nixlore.dev>
References: <309198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309198/commits/0b01dbcf2564dd305e58fbb7e6672ccde0cbc276
X-GitHub-Login: paladhammika
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tipitaka-pali-reader/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ti/tipitaka-pali-reader/package.nix b/pkgs/by-name/ti/tipitaka-pali-reader/package.nix
index 0eca0f4f1bf1..ed5a4c5ba593 100644
--- a/pkgs/by-name/ti/tipitaka-pali-reader/package.nix
+++ b/pkgs/by-name/ti/tipitaka-pali-reader/package.nix
@@ -49,6 +49,5 @@ appimageTools.wrapType2 {
     homepage = "https://americanmonk.org/tipitaka-pali-reader/";
     license = licenses.gpl3;
     mainProgram = "tipitaka-pali-reader";
-    maintainers = with maintainers; [ paladhammika ];
   };
 }
