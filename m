From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] colordiff: set meta.mainProgram
Date: Tue, 12 Dec 2023 01:49:17 +0000
Message-ID: <273691.patch.3e74d5e438f2@nixpkgs.nixlore.dev>
In-Reply-To: <273691@nixpkgs.nixlore.dev>
References: <273691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273691/commits/3e74d5e438f29e7d93bef7cccac1f6f646e39cb5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a4824dbc6abf4f82c65f032ae9d3cc7b7ef8985)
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
