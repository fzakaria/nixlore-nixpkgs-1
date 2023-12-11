From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] colordiff: set meta.mainProgram
Date: Mon, 11 Dec 2023 20:50:21 +0000
Message-ID: <273635.patch.8a4824dbc6ab@nixpkgs.nixlore.dev>
In-Reply-To: <273635@nixpkgs.nixlore.dev>
References: <273635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273635/commits/8a4824dbc6abf4f82c65f032ae9d3cc7b7ef8985
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/colordiff/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/colordiff/default.nix b/pkgs/tools/text/colordiff/default.nix
index 4146429e2839..69473bd2c6f6 100644
--- a/pkgs/tools/text/colordiff/default.nix
+++ b/pkgs/tools/text/colordiff/default.nix
@@ -35,5 +35,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ SuperSandro2000 ];
+    mainProgram = "colordiff";
   };
 }
