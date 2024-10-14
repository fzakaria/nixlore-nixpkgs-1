From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nufmt: add meta.mainProgram
Date: Mon, 14 Oct 2024 21:22:36 +0000
Message-ID: <348627.patch.b0be0a580d4d@nixpkgs.nixlore.dev>
In-Reply-To: <348627@nixpkgs.nixlore.dev>
References: <348627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348627/commits/b0be0a580d4d5b3803b81753f5dcd7d43b4eb4ac
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index 75ea05cacc24..fa6f212b94d1 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -31,5 +31,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/nushell/nufmt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iogamaster ];
+    mainProgram = "nufmt";
   };
 }
