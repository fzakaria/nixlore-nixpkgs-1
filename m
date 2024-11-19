From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] mvfst: add techknowlogick to maintainers
Date: Tue, 19 Nov 2024 15:14:12 +0000
Message-ID: <357299.patch.43f00119fdb1@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/43f00119fdb1fb244ac8c92a2e05d61192ad857b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01eddf68ddef3292efb478616a613e5adff45ad0)
---
 pkgs/by-name/mv/mvfst/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index 9224a2d4ebc1..de686a269b51 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -144,6 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ris
       emily
+      techknowlogick
     ];
   };
 })
