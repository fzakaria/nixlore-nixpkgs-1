From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gkrellm: drop khumba from maintainers
Date: Tue, 17 Dec 2024 06:44:09 +0000
Message-ID: <365789.patch.444e4e5d9765@nixpkgs.nixlore.dev>
In-Reply-To: <365789@nixpkgs.nixlore.dev>
References: <365789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365789/commits/444e4e5d97651561a5ceac5d5dbd0097a8805694
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gkrellm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/gkrellm/default.nix b/pkgs/applications/misc/gkrellm/default.nix
index 2dbea2e45f59..d99d9cf44b31 100644
--- a/pkgs/applications/misc/gkrellm/default.nix
+++ b/pkgs/applications/misc/gkrellm/default.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation rec {
 
     homepage = "http://gkrellm.srcbox.net";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ khumba ];
     platforms = platforms.linux;
   };
 }
