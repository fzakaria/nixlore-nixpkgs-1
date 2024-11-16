From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrbk: add mainProgram
Date: Sat, 16 Nov 2024 04:25:56 +0000
Message-ID: <356352.patch.2e4897801d23@nixpkgs.nixlore.dev>
In-Reply-To: <356352@nixpkgs.nixlore.dev>
References: <356352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356352/commits/2e4897801d232a35d90edf3ba9513271b9811d09
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 846ac99b901913827ace726d479e21388648dda2)
---
 pkgs/by-name/bt/btrbk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bt/btrbk/package.nix b/pkgs/by-name/bt/btrbk/package.nix
index 9a83e98fc45e..19dcb047f2e9 100644
--- a/pkgs/by-name/bt/btrbk/package.nix
+++ b/pkgs/by-name/bt/btrbk/package.nix
@@ -69,5 +69,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     platforms = platforms.unix;
     maintainers = with maintainers; [ asymmetric ];
+    mainProgram = "btrbk";
   };
 }
