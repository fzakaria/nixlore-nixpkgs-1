From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rmpc: set meta.platforms to linux
Date: Mon, 12 Aug 2024 01:20:15 +0000
Message-ID: <334026.patch.4fb3297389c0@nixpkgs.nixlore.dev>
In-Reply-To: <334026@nixpkgs.nixlore.dev>
References: <334026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334026/commits/4fb3297389c0c8d036dcef4f6af47b94d652eda3
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmpc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
index 0ef3703801d3..6efe7b07a43a 100644
--- a/pkgs/by-name/rm/rmpc/package.nix
+++ b/pkgs/by-name/rm/rmpc/package.nix
@@ -50,5 +50,6 @@ rustPlatform.buildRustPackage rec {
     '';
     maintainers = with lib.maintainers; [ donovanglover ];
     mainProgram = "rmpc";
+    platforms = lib.platforms.linux;
   };
 }
