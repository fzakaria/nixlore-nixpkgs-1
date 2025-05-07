From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whipper: add mainProgram
Date: Wed, 07 May 2025 08:03:47 +0000
Message-ID: <404868.patch.3e7e1fec6707@nixpkgs.nixlore.dev>
In-Reply-To: <404868@nixpkgs.nixlore.dev>
References: <404868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404868/commits/3e7e1fec67073f46c55bcc7b72c20cf4e58485f1
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whipper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wh/whipper/package.nix b/pkgs/by-name/wh/whipper/package.nix
index 1d9019d97773..441cee30fe16 100644
--- a/pkgs/by-name/wh/whipper/package.nix
+++ b/pkgs/by-name/wh/whipper/package.nix
@@ -123,5 +123,6 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with maintainers; [ emily ];
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
+    mainProgram = "whipper";
   };
 }
