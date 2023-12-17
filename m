From: "Thea Heinen" <theinen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sassc: set meta.mainProgram
Date: Sun, 17 Dec 2023 16:25:02 +0000
Message-ID: <275017.patch.12f105ce2562@nixpkgs.nixlore.dev>
In-Reply-To: <275017@nixpkgs.nixlore.dev>
References: <275017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275017/commits/12f105ce2562e01470c80ca13695172f836c6c40
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sassc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/sassc/default.nix b/pkgs/development/tools/sassc/default.nix
index 54f744a1608e..15995303748f 100644
--- a/pkgs/development/tools/sassc/default.nix
+++ b/pkgs/development/tools/sassc/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
     description = "A front-end for libsass";
     homepage = "https://github.com/sass/sassc/";
     license = licenses.mit;
+    mainProgram = "sassc";
     maintainers = with maintainers; [ codyopel pjones ];
     platforms = platforms.unix;
   };
