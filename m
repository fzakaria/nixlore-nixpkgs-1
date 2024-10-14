From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nufmt: add maintainer khaneliman
Date: Mon, 14 Oct 2024 21:22:39 +0000
Message-ID: <348627.patch.36ca2a6cfbb6@nixpkgs.nixlore.dev>
In-Reply-To: <348627@nixpkgs.nixlore.dev>
References: <348627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348627/commits/36ca2a6cfbb60ec304df5dc9d4f91a68f0cf2fbe
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index 4d398f3478a1..28f16ade6679 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -36,7 +36,10 @@ rustPlatform.buildRustPackage rec {
     description = "Nushell formatter";
     homepage = "https://github.com/nushell/nufmt";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ iogamaster ];
+    maintainers = with lib.maintainers; [
+      iogamaster
+      khaneliman
+    ];
     mainProgram = "nufmt";
   };
 }
