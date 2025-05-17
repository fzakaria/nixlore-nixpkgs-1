From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whipper: add mainProgram
Date: Sat, 17 May 2025 09:04:22 +0000
Message-ID: <407848.patch.0e672d7f1ec2@nixpkgs.nixlore.dev>
In-Reply-To: <407848@nixpkgs.nixlore.dev>
References: <407848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407848/commits/0e672d7f1ec25037c1ceba76e995048b886b9608
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e7e1fec67073f46c55bcc7b72c20cf4e58485f1)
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
