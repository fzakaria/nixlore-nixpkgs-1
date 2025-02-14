From: "Manfred Gawlas" <manfredgawlas12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pdftms: maintainers fix
Date: Fri, 14 Feb 2025 14:09:31 +0000
Message-ID: <382059.patch.5d4d6ef9c89d@nixpkgs.nixlore.dev>
In-Reply-To: <382059@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059/commits/5d4d6ef9c89d513fbf5bbe91b3a60c378282fb69
X-GitHub-Login: pingponghero12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdftms/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
index 47e60d2709bc..ca6d01c73c7b 100644
--- a/pkgs/by-name/pd/pdftms/package.nix
+++ b/pkgs/by-name/pd/pdftms/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation {
     description = "PDF TUI Managment System";
     homepage = "https://github.com/pingponghero12/pdftms";
     license = licenses.mit;
-    maintainers = with maintainers; [ pingponghero12 ];
     platforms = platforms.linux;
   };
 }
