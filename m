From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-chameleon-gnupg: set meta.mainProgram
Date: Mon, 25 Nov 2024 14:57:02 +0000
Message-ID: <359023.patch.e77e86d5e047@nixpkgs.nixlore.dev>
In-Reply-To: <359023@nixpkgs.nixlore.dev>
References: <359023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359023/commits/e77e86d5e04782a19f8bdf7f9c99d5eb6794c1e3
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 372749941cb4..0ea596c07ab8 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -44,5 +44,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ nickcao ];
+    mainProgram = "gpg-sq";
   };
 }
