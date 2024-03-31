From: "Cabia Rangris" <me@cab404.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/bo/boosteroid/package.nix
Date: Sun, 31 Mar 2024 01:07:36 +0000
Message-ID: <300361.patch.c5da52e1f2c7@nixpkgs.nixlore.dev>
In-Reply-To: <300361@nixpkgs.nixlore.dev>
References: <300361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300361/commits/c5da52e1f2c708f7bccfb028dc950b776ced8cc8
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boosteroid/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/boosteroid/package.nix b/pkgs/by-name/bo/boosteroid/package.nix
index 7c02d41ec2a4..b7d87c7a64a3 100644
--- a/pkgs/by-name/bo/boosteroid/package.nix
+++ b/pkgs/by-name/bo/boosteroid/package.nix
@@ -112,6 +112,7 @@ stdenv.mkDerivation {
     description = "Boosteroid cloud gaming client";
     maintainers = with maintainers; [cab404];
     license = licenses.unfree;
+    mainProgram = "Boosteroid";
     platforms = ["x86_64-linux"];
   };
 }
