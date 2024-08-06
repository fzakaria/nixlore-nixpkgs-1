From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umpire: fix source hash
Date: Tue, 06 Aug 2024 11:36:57 +0000
Message-ID: <332701.patch.f50542538e07@nixpkgs.nixlore.dev>
In-Reply-To: <332701@nixpkgs.nixlore.dev>
References: <332701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332701/commits/f50542538e071c7106426c62ddfaab22a83fa509
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umpire/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/um/umpire/package.nix b/pkgs/by-name/um/umpire/package.nix
index 075084affdd1..17fae99e313f 100644
--- a/pkgs/by-name/um/umpire/package.nix
+++ b/pkgs/by-name/um/umpire/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "LLNL";
     repo = "umpire";
     rev = "v${version}";
-    hash = "sha256-T3f5zFaDri7v09/LNJE7v45Nosx9QQjTptnuFREk6PM=";
+    hash = "sha256-JbYaJe4bqlB272aZxB3Amw8fX/pmZr/4/7kaukAiK8c=";
     fetchSubmodules = true;
   };
 
